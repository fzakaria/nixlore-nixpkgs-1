From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Allow not configuring the intermediatePasswordFile
Date: Tue, 08 Jul 2025 22:53:37 +0000
Message-ID: <410589.rc2193564522@nixpkgs.nixlore.dev>
In-Reply-To: <410589.patch.8c51e99b96d8@nixpkgs.nixlore.dev>
References: <410589@nixpkgs.nixlore.dev> <410589.patch.8c51e99b96d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410589#discussion_r2193564522
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -109,11 +112,18 @@ in
> [...]
>            ExecStart = [
>              "" # override upstream
> -            "${cfg.package}/bin/step-ca /etc/smallstep/ca.json --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
> +            "${cfg.package}/bin/step-ca /etc/smallstep/ca.json${
> +              if cfg.intermediatePasswordFile != null then
> +                " --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
> +              else
> +                ""

```suggestion
            "${cfg.package}/bin/step-ca /etc/smallstep/ca.json" 
            + lib.optionalString (cfg.intermediatePasswordFile != null) " --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
```
pedantic
