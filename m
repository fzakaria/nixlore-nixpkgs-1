From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamripper: fix build
Date: Thu, 12 Jun 2025 13:58:29 +0000
Message-ID: <415992.rc2142837186@nixpkgs.nixlore.dev>
In-Reply-To: <415992.patch.959cf4ce561c@nixpkgs.nixlore.dev>
References: <415992@nixpkgs.nixlore.dev> <415992.patch.959cf4ce561c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415992#discussion_r2142837186
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamripper/package.nix b/pkgs/by-name/st/streamripper/package.nix
> @@ -18,6 +19,21 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-30bz7CDmbq+Bd+jTKSq7aJsXUJQAQp3nnJZvt3Qbp8Q=";
> +    })
> +    (fetchDebianPatch {
> +      inherit pname version;
> +      debianRevision = "2";
> +      patch = "873964-http";
> +      hash = "sha256-D6koUCbnJHtRuq2zZy9VrxymuGXN1COacbQhphgB8qo=";
> +    })

```suggestion
    # fix build with gcc 14
    (fetchDebianPatch {
      inherit pname version;
      debianRevision = "2";
      patch = "1075541-gcc14";
      hash = "sha256-30bz7CDmbq+Bd+jTKSq7aJsXUJQAQp3nnJZvt3Qbp8Q=";
    })
    # <functionality>
    (fetchDebianPatch {
      inherit pname version;
      debianRevision = "2";
      patch = "873964-http";
      hash = "sha256-D6koUCbnJHtRuq2zZy9VrxymuGXN1COacbQhphgB8qo=";
    })
```
Always make it obvious why the patch is needed, either by comment or by name
