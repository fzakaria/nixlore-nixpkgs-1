From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021_8: windows and optional static build support
Date: Sat, 24 Feb 2024 15:35:12 +0000
Message-ID: <290181.rc1501591442@nixpkgs.nixlore.dev>
In-Reply-To: <290181.patch.13159184bb7b@nixpkgs.nixlore.dev>
References: <290181@nixpkgs.nixlore.dev> <290181.patch.13159184bb7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290181#discussion_r1501591442
X-GitHub-Login: RaitoBezarius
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

I think we have something like `stdenv.isStatic` or similar around in the code, you can consider using it for that.
