From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Thu, 02 Jan 2025 15:43:48 +0000
Message-ID: <370232.rc1901005277@nixpkgs.nixlore.dev>
In-Reply-To: <370232.rc1900909142@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.rc1900909142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1901005277
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -40,21 +40,27 @@ let
>          result
>      );
>  
> +  allowFinalAttrs = f: lib.mirrorFunctionArgs f (args: f (lib.fix (lib.toFunction args)));

OK. I just think that it should be in lib on the final form. It'll likely be reused by other builder implementations.
