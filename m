From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 14:36:26 +0000
Message-ID: <296718.rc1545703004@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1541087251@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1541087251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545703004
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +        umask 0177
> +        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
> +          | .[0].appservice.hs_token = .[1].hs_token
> +          | .[0]' '${settingsFile}' '${registrationFile}' \
> +          > '${settingsFile}.tmp'
> +        mv '${settingsFile}.tmp' '${settingsFile}'
> +        umask $old_umask

I'm also still not sold on avoiding regenerating the registration. By externally generating the registration file I have already avoided lots of bugs because the registration is stale.

It seems that there are only a few bits of state we actually need:

- `hs_token`
- `as_token`
- `sender_localpart`

`hs_token` and `as_token` should be copied into the main config anyways. So I wonder what re-generating the registration does. Maybe it just copies them so that isn't an issue?

`sender_localpart` appears to be randomly generated but doesn't need to be. I just have it fixed to `mautrix-meta-facebook`. I don't think it would be an issue to do that. However the registration generation step doesn't pull this from the config so if we want to fix it we would need to update or generate the registration outself.

The advantage is that we can now update the values that should be updated. Notably:

- `id`. Doesn't really matter but is nice.
- `url` Should always be up-to-date.
- `rate_limited`, `push_ephemeral`, ... These are all configuration for the homeserver that should be updated as the bridge takes advantage of new changes.
- `users`. Should be updated if the bridge user templates are updated. But this is a pretty disruptive change so shouldn't be a common change past initial generation.

Basically this file mixes state and configuration which is unfortunate. The current approach is probably fine as I don't think anything major should change once you have the bridge configured. However it does cause a lot of confusion while you are configuring the bridge as some settings get stuck and it isn't clear why. There is also minor long-term maintenance with various flags but that is much less of an issue.

Just for the record this is what my registration looks like right now:

```nix
registrationData = {
	as_token = secrets.as_token;
	hs_token = secrets.hs_token;

	id = cfg-settings.appservice.id;
	url = cfg-settings.appservice.address;
	sender_localpart = cfg-settings.appservice.id;

	namespaces = {
		users = [{
			exclusive = true;
			regex = "^${lib.escapeRegex "@${cfg-settings.appservice.bot.username}:${cfg-settings.homeserver.domain}"}$";
		} {
			exclusive = true;
			# Note, this isn't fully reusable but could probably be made by properly massaging `bridge.username_template`.
			regex = "^@facebook_.*:${lib.escapeRegex cfg-settings.homeserver.domain}$";
		}];
		aliases = [];
	};

	# Ideally these would come from the bridge binary, but updating them manually isn't very difficult and can allow working around bugs more easily.
	rate_limited = false;
	"de.sorunome.msc2409.push_ephemeral" = true;
	push_ephemeral = true;
};
```

Of course I think this isn't the interesting part, the interesting part is how to deploy this without putting `as_token` and `hs_token` into the Nix store.

Given the current state of things I think my preferred solution would be something like this:

1. If registration exists and `hs_token` or `as_token` aren't set substitute from the registration into the config.
2. Regenerate the registration.
3. Update `hs_token`, `as_token`, `id` and `sender_localpart` from the config.

This way the registration is always up to date, with the only exception being if the `hs_token` and `as_token` aren't explicitly set in the config they will be auto-generated and preserved.

A cleaner approach may be to completely separate `hs_token` and `as_token` into a separate secrets file, then just substitute them into both the config and registration. This file can either be provide by the user (example via `nixops`) or automatically generated on first start. Then the actual state is completely separated from the config.

But I think the current approach is probably fine.
