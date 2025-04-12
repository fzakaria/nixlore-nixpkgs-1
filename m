From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 16:31:56 +0000
Message-ID: <397316.rc2040689964@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040689964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -107,29 +90,42 @@ in
> [...]
> +        "postsrsd-generate-secrets.service"
> +      ];
>        before = [ "postfix.service" ];
>        wantedBy = [ "multi-user.target" ];
> -
> -      path = [ pkgs.coreutils ];
> +      requires = [ "postsrsd-generate-secrets.service" ];
> +      confinement.enable = true;

```suggestion
      confinement.enable = true;
      
      preScript = ''
        if [ ! -e "${cfg.secretsFile}" ]; then
          echo "Secrets file not found, autogenerating..."
          DIR="$(dirname "${cfg.secretsFile}")"
          install -m 750 -o ${cfg.user} -g ${cfg.group} -d "$DIR"
          install -m 600 -o ${cfg.user} -g ${cfg.group} <(dd if=/dev/random bs=18 count=1 | base64) "${cfg.secretsFile}"
        fi
      '';
```
