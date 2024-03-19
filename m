From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davfs2: Convert extraConfig to freeform type (RFC42)
Date: Tue, 19 Mar 2024 11:06:23 +0000
Message-ID: <297014.rc1530155046@nixpkgs.nixlore.dev>
In-Reply-To: <297014.patch.8616aca59a9c@nixpkgs.nixlore.dev>
References: <297014@nixpkgs.nixlore.dev> <297014.patch.8616aca59a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297014#discussion_r1530155046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
> @@ -39,23 +41,30 @@ in
> [...]
> +        freeformType = format.type;
> +      };
> +      default = {};
> +      example = literalExpression '' {
> +        kernel_fs = "coda";
> +        proxy = "foo.bar:8080";
> +        use_locks = 0;
> +      } '';

```suggestion
      example = literalExpression ''
        {
          kernel_fs = "coda";
          proxy = "foo.bar:8080";
          use_locks = 0;
        }
      '';
```
otherwise the doc renders it wrong
