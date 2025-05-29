From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Thu, 29 May 2025 16:25:37 +0000
Message-ID: <409394.rc2114312294@nixpkgs.nixlore.dev>
In-Reply-To: <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2114312294
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1164,6 +1164,29 @@ with pkgs;
> [...]
> +      };
> +    }).overrideAttrs
> +      (oldAttrs: {
> +        name = "${oldAttrs.pname}-minimal-${oldAttrs.version}";
> +        meta = oldAttrs.meta // {
> +          description = "${oldAttrs.meta.description} (minimal JRE)";
> +        };
> +      });

Looking at the other packages with variants, I don't think we should override the `pname`/`name` and `description` (though I understand where the description override is coming from since it's not always obvious what a variant changes when looking at variants in the Nixpkgs package browser).
