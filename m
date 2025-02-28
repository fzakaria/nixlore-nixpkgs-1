From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] emilua: 0.10.1 -> 0.11.1, update plugins
Date: Fri, 28 Feb 2025 23:52:02 +0000
Message-ID: <385926.rc1976127175@nixpkgs.nixlore.dev>
In-Reply-To: <385926.rc1976125158@nixpkgs.nixlore.dev>
References: <385926@nixpkgs.nixlore.dev> <385926.rc1976125158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385926#discussion_r1976127175
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -89,8 +89,7 @@ stdenv.mkDerivation (self: {
>    dontUseCmakeConfigure = true;
>  
>    mesonFlags = [
> -    (lib.mesonBool "enable_file_io" true)
> -    (lib.mesonBool "enable_io_uring" true)
> +    (lib.mesonBool "enable_io_uring" false)

BTW I was in a back and forth with upstream to try to fix it. Previously it failed some of the tests, now all of them fail because it checks for uring in initialization time.
