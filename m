From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: fix $PATH
Date: Thu, 18 Apr 2024 08:29:30 +0000
Message-ID: <302423.rc1570256022@nixpkgs.nixlore.dev>
In-Reply-To: <302423.patch.00c8ee66dfe4@nixpkgs.nixlore.dev>
References: <302423@nixpkgs.nixlore.dev> <302423.patch.00c8ee66dfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302423#discussion_r1570256022
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -19,9 +19,10 @@ stdenv.mkDerivation rec {
> [...]
>          # Override default argv[0] setting so LilyPond can find
>          # its Scheme libraries.
> -        wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
> -                         --set PATH "${ghostscript}/bin" \
> -                         --argv0 "$f"
> +        wrapProgram "$f" \
> +          --set GUILE_AUTO_COMPILE 0 \
> +          --set PATH "${lib.makeBinPath [ ghostscript coreutils "$out" ]}" \

```suggestion
          --set PATH "${lib.makeBinPath [ ghostscript coreutils (placeholder "out") ]}" \
```

Maybe this is better? Dealing with bash variables in Nix functions is dangerous.
