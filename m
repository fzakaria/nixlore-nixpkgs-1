From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gdtoolkit: 3.3.1 -> 4.2.2
Date: Fri, 03 May 2024 18:55:42 +0000
Message-ID: <308817.rc1589623624@nixpkgs.nixlore.dev>
In-Reply-To: <308817.r2038828326@nixpkgs.nixlore.dev>
References: <308817@nixpkgs.nixlore.dev> <308817.r2038828326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308817#discussion_r1589623624
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
> @@ -24,7 +24,7 @@ let
>  in
>  python.pkgs.buildPythonApplication rec {
>    pname = "gdtoolkit";
> -  version = "3.3.1";
> +  version = "4.2.2";

You might also need to change the hash on line 34, otherwise it will fetch the old code. The easiest way is to replace the current hash with `lib.fakeSha256`and than build the package. Nix will then complain about the hash missmatch and give you the new hash.
