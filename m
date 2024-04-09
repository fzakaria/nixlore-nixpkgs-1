From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: fix $PATH
Date: Tue, 09 Apr 2024 13:20:40 +0000
Message-ID: <302423.rc1557620279@nixpkgs.nixlore.dev>
In-Reply-To: <302423.patch.00c8ee66dfe4@nixpkgs.nixlore.dev>
References: <302423@nixpkgs.nixlore.dev> <302423.patch.00c8ee66dfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302423#discussion_r1557620279
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>          # Override default argv[0] setting so LilyPond can find
>          # its Scheme libraries.
>          wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
> -                         --set PATH "${ghostscript}/bin" \
> +                         --set PATH "${ghostscript}/bin:${coreutils}/bin:$out/bin" \

Is this needed for all of `$out/bin/*` or only some, such as `musicxml2ly`? I guess I only (directly) use `lilypond` in practice and haven't hit this issue.
