From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 08:46:30 +0000
Message-ID: <314173.rc1613108072@nixpkgs.nixlore.dev>
In-Reply-To: <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1613108072
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -21,6 +21,7 @@ let
>        sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env --preserve-env=PYTHONPATH'
>      fi
>      export $(cat ${environmentFile} | xargs)
> +    ${lib.optionals (cfg.settingsFile != null) "export $(cat ${cfg.settingsFile} | xargs)"}

`lib.optionals` expects list, use `lib.optionalString` instead.
```suggestion
    ${lib.optionalString (cfg.settingsFile != null) "export $(cat ${cfg.settingsFile} | xargs)"}
```
