From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 15:35:50 +0000
Message-ID: <372723.rc1944944660@nixpkgs.nixlore.dev>
In-Reply-To: <372723.rc1944281218@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.rc1944281218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944944660
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpt4all/duckx-fix.patch b/pkgs/by-name/gp/gpt4all/duckx-fix.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -451,7 +451,7 @@ else()
> +     target_link_libraries(chat PRIVATE pdfium)
> + endif()
> + target_link_libraries(chat
> +-    PRIVATE llmodel SingleApplication fmt::fmt duckx::duckx QXlsx)
> ++    PRIVATE llmodel SingleApplication fmt::fmt duckx QXlsx)

Basically, add in the derivation, below `src`:
```nix
postPatch = ''
  substituteInPlace CMakeLists.txt \
    --replace-fail "duckx::duckx QXlsx" "duckx QXlsx"
'';
```
