From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix,stdenv}: log hook information only if NIX_DEBUG >= 1; provide means to set it
Date: Wed, 31 Jul 2024 22:09:35 +0000
Message-ID: <331383.rc1699158099@nixpkgs.nixlore.dev>
In-Reply-To: <331383.rc1699155334@nixpkgs.nixlore.dev>
References: <331383@nixpkgs.nixlore.dev> <331383.rc1699155334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331383#discussion_r1699158099
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -161,6 +164,9 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      patchShebangs --build tests
> +  '' + lib.optionalString (withNixDebug != null) ''
> +    grep -r -l -Z -e 'env."NIX_LOG_FD".*"2"' src | \
> +      xargs -0 sed -i '/NIX_LOG_FD.*2/a env["NIX_DEBUG"] = "${toString withNixDebug}";'

I'm going to collect more feedback before investing the work to do that, especially if the idea itself gets mondo pushback from others. Having it work with upstream support definitely is "the right way", for sure.
