From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reposilite: init module
Date: Wed, 12 Feb 2025 17:02:05 +0000
Message-ID: <381197.rc1953068670@nixpkgs.nixlore.dev>
In-Reply-To: <381197.patch.3a856acfc912@nixpkgs.nixlore.dev>
References: <381197@nixpkgs.nixlore.dev> <381197.patch.3a856acfc912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381197#discussion_r1953068670
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/reposilite.nix b/nixos/tests/reposilite.nix
> @@ -0,0 +1,46 @@
> [...]
> +              CREATE USER 'reposilite'@'localhost' IDENTIFIED BY 'ReposiliteDBPass';
> +              GRANT ALL PRIVILEGES ON reposilite.* TO 'reposilite'@'localhost';
> +              FLUSH PRIVILEGES;
> +            '';
> +          };
> +
> +          reposilite = {
> +            enable = true;

```suggestion
            enable = true;
            plugins = with pkgs.reposilitePlugins; [ checksum groovy ];
```
