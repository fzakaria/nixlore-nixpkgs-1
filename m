From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Mon, 20 Nov 2023 07:47:34 +0000
Message-ID: <268600.rc1398765997@nixpkgs.nixlore.dev>
In-Reply-To: <268600.patch.3a4be8aa4b62@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev> <268600.patch.3a4be8aa4b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#discussion_r1398765997
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
> @@ -18,15 +18,12 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

```suggestion
  patches = [
```
