From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021_8: windows and optional static build support
Date: Mon, 26 Feb 2024 04:28:30 +0000
Message-ID: <290181.rc1502030120@nixpkgs.nixlore.dev>
In-Reply-To: <290181.rc1501591442@nixpkgs.nixlore.dev>
References: <290181@nixpkgs.nixlore.dev> <290181.rc1501591442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290181#discussion_r1502030120
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -62,6 +65,12 @@ stdenv.mkDerivation rec {
>        --replace 'conformance_resumable_tasks' ""
>    '';
>  
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!static))

I've changed it to `static ? stdenv.hostPlatform.isStatic` which seems to be the most common way of doing things if you grep this repo for `static \?`. Note tbb doesn't actually build via linux `pkgsStatic` yet for a reason that IMO is out of scope of this PR:
```
tbb-static-x86_64-unknown-linux-musl> CMake Error at test/CMakeLists.txt:29 (add_executable):
tbb-static-x86_64-unknown-linux-musl>   The target name "conformance/.cpp" is reserved or not valid for certain
tbb-static-x86_64-unknown-linux-musl>   CMake features, such as generator expressions, and may result in undefined
tbb-static-x86_64-unknown-linux-musl>   behavior.
```
