From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:38:57 +0000
Message-ID: <388939.rc2373158912@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373158912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +          IRB.conf[:SAVE_HISTORY] = nil
> +          IRB.conf[:EVAL_HISTORY] = nil
> +        '';
> +
> +        wrapper = pkgs.writeShellScriptBin "postal-wrapper" ''
> +          export IRBRC=${irbRc}
> +          export POSTAL_CONFIG_FILE_PATH=${postalConfigFile}
> +          ${lib.optionalString (cfg.environmentFile != null) "export $(cat ${cfg.environmentFile} | xargs)"}

```suggestion
          ${lib.optionalString (cfg.environmentFile != null) ''export "$(cat "${cfg.environmentFile}" | xargs)"''}
```
