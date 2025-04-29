From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init at 0.10.10
Date: Tue, 29 Apr 2025 14:46:34 +0000
Message-ID: <383512.rc2066738778@nixpkgs.nixlore.dev>
In-Reply-To: <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev> <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512#discussion_r2066738778
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  buildXremap =
> +    {
> +      suffix ? "",
> +      features ? [ ],
> +      descriptionSuffix ? "",
> +    }:
> +    rustPlatform.buildRustPackage {

```suggestion
    }:
    assert descriptionSuffix != "" && features != [ ];
    rustPlatform.buildRustPackage {
```
If I understand correctly the package wouldn't work with no features enabled
