From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 10:39:55 +0000
Message-ID: <425378.rc2207119025@nixpkgs.nixlore.dev>
In-Reply-To: <425378.rc2207096898@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev> <425378.rc2207096898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#discussion_r2207119025
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
> @@ -25,7 +25,8 @@ python3Packages.buildPythonApplication rec {
>      runHook preInstall
>      mkdir -p $out/{bin,share/pdfid}
>      cp -a * $out/share/pdfid/
> -    makeBinaryWrapper ${lib.getExe python3} $out/bin/${meta.mainProgram} \
> +    makeWrapper ${lib.getExe python3} $out/bin/${meta.mainProgram} \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \

To have a working binary in `$out/bin`, yes.
