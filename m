From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 12 Dec 2023 02:51:01 +0000
Message-ID: <273665.rc1423344059@nixpkgs.nixlore.dev>
In-Reply-To: <273665@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423344059
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -14,17 +15,18 @@
>    # see http://dlib.net/compile.html
>  , sse4Support ? stdenv.hostPlatform.sse4_1Support
>  , avxSupport ? stdenv.hostPlatform.avxSupport
> -, cudaSupport ? true
> +, cudaSupport ? config.cudaSupport
> +, cudaPackages ? { }

`? { }` not required anymore
