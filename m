From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: support for more writers
Date: Sun, 14 Jan 2024 23:42:07 +0000
Message-ID: <281039.rc1451826624@nixpkgs.nixlore.dev>
In-Reply-To: <281039.patch.1e7dc0e1b83e@nixpkgs.nixlore.dev>
References: <281039@nixpkgs.nixlore.dev> <281039.patch.1e7dc0e1b83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281039#discussion_r1451826624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -185,6 +185,46 @@ rec {
> [...]
> +  # Like writeScript but the first line is a shebang to lua
> +  #
> +  # Example:
> +  #   writeLua "example" ''
> +  #    print("hello world")
> +  #   ''
> +  writeLua = makeScriptWriter {
> +    interpreter = "${pkgs.lua}/bin/lua";

We could use lib.getExe here and for the other interpreters
