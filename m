From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 21:22:01 +0000
Message-ID: <328519.rc1684993055@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189282411@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189282411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1684993055
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +      cp -r dist/${stdenv.targetPlatform.parsed.kernel.name}_${goarch stdenv.targetPlatform}/encore-go/* $out/share/go
> +      ln -s $out/share/go/bin/go $out/bin
> +      mv $out/bin/go $out/bin/go-encore
> +    '';
> +
> +  meta = with lib; {
> +    description = "Encore's rolling fork of Go with added automatic tracing & instrumentation";

Ideally `meta.description` does not mention the package name, yet here it seems useful as this sub-package is tied to `encore`. Feel free to disregard this suggestions if it provides too little value.
```suggestion
    description = "Rolling fork of Go with added automatic tracing and instrumentation for use with the encore package";
```
