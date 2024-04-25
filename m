From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Patch RPATH for pre-built node modules in vesktop, terra-station, standardnotes, and logseq
Date: Thu, 25 Apr 2024 00:53:21 +0000
Message-ID: <306421.rc1578675412@nixpkgs.nixlore.dev>
In-Reply-To: <306421.rc1578670186@nixpkgs.nixlore.dev>
References: <306421@nixpkgs.nixlore.dev> <306421.rc1578670186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306421#discussion_r1578675412
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -133,6 +136,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ];
> +    in
> +    ''
> +      find $out/ -name '*.node' -exec patchelf \
> +        --add-rpath "${libPath}" \
> +        {} \;
> +    '';
> +

Yeah, this works for `vesktop` and `logseq`, but not for `terra-station` and `standardnotes`, where we need to un- and repack the upstream `asar`.
