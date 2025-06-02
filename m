From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Mon, 02 Jun 2025 13:13:09 +0000
Message-ID: <397316.rc2121116663@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2121116663
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,16 +7,52 @@
> [...]
> +    domains = ${libconfuseDomains}
> +    separator = "${cfg.separator}"
> +    socketmap = "unix:${runtimeDirectory}/socket"
> +
> +    # Disable postsrsd's jailing in favor of confinement with systemd.
> +    unprivileged-user = ""
> +    chroot-dir = ""
> +  '';

@bennofs this is where the new 2.0 config file is written. There is ongoing work in #401565 to support arbitrary options via a freeform `settings` option, but currently the module only supports a few explicitly maintained options.

As a temporary measure, we could introduce an `extraConfig` options for adding additional lines to the config file, however that'd be deprecated once freeform settings is supported.

> - ``srs-domain`` to the value from ``SRS_DOMAIN``

This means the old (removed) `domain` option should map to a config file option `srs-domain`.

@jfly was this just missed during the PR? Could we add the removed `domain` option back and use it to set `srs-domain` if the option is defined?

> - ``domains`` to the list of values from ``SRS_EXCLUDE_DOMAINS``

This means if you were configuring `excludeDomains` in 1.0, you should now configure `domains` in 2.0.

We _do_ have a `domains` option, so this should be possible.

@jfly is it therefore possible for us to replace the `excludeDomains` removal module with a rename module?
