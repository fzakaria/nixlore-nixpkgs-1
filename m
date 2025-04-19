From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Sat, 19 Apr 2025 00:04:48 +0000
Message-ID: <388855.rc2051265421@nixpkgs.nixlore.dev>
In-Reply-To: <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2051265421
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
> @@ -2,43 +2,84 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/eztrace-lib/eztrace_otf2.c \
> +      --replace-fail "/bin/rm" "rm"
> +    substituteInPlace cmake_modules/FindOTF2.cmake \
> +      --replace-fail "find_program(OTF2_CONFIG otf2-config REQUIRED)" \
> +                     "find_program(OTF2_CONFIG "${lib.getExe' otf2 "otf2-config"}" REQUIRED)"
> +    substituteInPlace cmake_modules/FindOTF2.cmake \

```suggestion
    substituteInPlace cmake_modules/FindOTF2.cmake \
      --replace-fail "find_program(OTF2_CONFIG otf2-config REQUIRED)" \
                     "find_program(OTF2_CONFIG "${lib.getExe' otf2 "otf2-config"}" REQUIRED)" \
```
