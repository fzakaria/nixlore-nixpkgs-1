From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloaty: 1.1 -> unstable-2023-11-06
Date: Fri, 24 Nov 2023 11:39:24 +0000
Message-ID: <268380.rc1404260878@nixpkgs.nixlore.dev>
In-Reply-To: <268380.patch.c20eff42cfbc@nixpkgs.nixlore.dev>
References: <268380@nixpkgs.nixlore.dev> <268380.patch.c20eff42cfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268380#discussion_r1404260878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bloaty/default.nix b/pkgs/development/tools/bloaty/default.nix
> @@ -1,23 +1,54 @@
> [...]
> +    # Build system relies on some of those source files
> +    rm -rf third_party/googletest third_party/abseil-cpp third_party/demumble
> +    ln -s ${gtest.src} third_party/googletest
> +    ln -s ${abseil-cpp.src} third_party/abseil-cpp
> +    ln -s ${demumble} third_party/demumble
> +    substituteInPlace CMakeLists.txt --replace "find_package(Python COMPONENTS Interpreter)" ""
> +    substituteInPlace CMakeLists.txt --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE"
> +    substituteInPlace CMakeLists.txt --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"

```suggestion
    substituteInPlace CMakeLists.txt \
      --replace "find_package(Python COMPONENTS Interpreter)" "" \
      --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE" \
      --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"
```
