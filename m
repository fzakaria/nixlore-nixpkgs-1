From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Tue, 19 Aug 2025 03:53:24 +0000
Message-ID: <423945.rc2283993918@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2283993918
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  prePatch = ''
> +    sed -e '42i #include <cstdint>' -i \
> +      engine/utilities/stringutils.h \
> +      engine/triangulation/facepair.h
> +    sed -e '16i cmake_policy(SET CMP0153 OLD)' -i \
> +      cmake/modules/FindSharedMimeInfo.cmake
> +    substituteInPlace python/regina/CMakeLists.txt \
> +      --replace-fail '$ENV{DESTDIR}${"$"}{Python_SITELIB}' \

```suggestion
      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' \
```
`''${` is how you write a literal `${` within an indented string in nix
