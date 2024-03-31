From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 16:52:06 +0000
Message-ID: <296718.rc1545735499@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1541087251@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1541087251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545735499
X-GitHub-Login: Rutherther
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

> What do you mean by this? 

I meant the `mautrix-meta --generate-registration`. At first I thought it would be great, but since I learned that it changes the values in config, including as_token and hs_token, I began to be afraid of what it could break.

> I'm not 100% sure what you are describing. Are you saying just replace the built-in registration with our own  script? Then extract the {as,hs}_token values and sub them into the config? I think that would work well.

i am suggesting doing approach like with `settingsFileUnsubstituted`, but for the `registrationFile`. And moreover, if the user does not configure the hs_token, as_token fields, they will be automatically generated - to still allow for approach where you don't want to use something like sops, and want to avoid having secrets in the store.

So there would be something like this to configure:
```
      registrationData = {
        id = cfg.settings.appservice.id;
        as_token = "$AS_TOKEN";
        hs_token = "$HS_TOKEN";

        namespaces = {
          users = [
            {
              exclusive = true;
              regex = escapeRegex "@${cfg.settings.appservice.bot_username}:${cfg.settings.homeserver.domain}";
            }
            {
              exclusive = true;
              regex = "@${puppetRegex}:${escapeRegex cfg.settings.homeserver.domain}";
            }
          ];
          aliases = [];
        };

        url = cfg.settings.appservice.address;
        sender_localpart = "mautrix-meta-sender";

        rate_limited = false;
        "de.sorunome.msc2409.push_ephemeral" = true;
        push_ephemeral = true;
      };
    };
```
Then it would be written into nix store by `pkgs.formats.yaml.generate`, and lastly, the registration service would `envsubst` this file into `/var/lib/mautrix-meta-X/meta-registration.yaml`. And in case AS_TOKEN, HS_TOKEN were missing, they would be generated. I am thinking of saving these into `/var/lib/mautrix-meta-X/secrets`, since both config and registration can get replaced and this seems like the easiest solution to make sure of not losing them.

I think that instead of using `yq`, we could stick to just `envsubst` even in the config.
