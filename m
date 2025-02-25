From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build against electron ABI
Date: Tue, 25 Feb 2025 15:54:40 +0000
Message-ID: <385029.rc1970068528@nixpkgs.nixlore.dev>
In-Reply-To: <385029.patch.65872bc4686c@nixpkgs.nixlore.dev>
References: <385029@nixpkgs.nixlore.dev> <385029.patch.65872bc4686c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385029#discussion_r1970068528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -31,6 +32,12 @@ let
>      rev = "822f8ea833a94fb48cd8e304ef8dc557b67a9f7b";
>      hash = "sha256-fum8zLRXb8xW8TwNyelIZVZR6XXsdPHSt1WDo+TX4CU=";
>    };
> +
> +  electron-headers = runCommand "electron-headers" { } ''
> +    mkdir -p $out
> +    tar -C $out --strip-components=1 -xvf ${electron.headers}
> +  '';

We should move this inside of electron tbh
