From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups vm tests: fix race condition, add more tests
Date: Sun, 27 Oct 2024 10:21:32 +0000
Message-ID: <338193.rc1818039403@nixpkgs.nixlore.dev>
In-Reply-To: <338193.rc1817979722@nixpkgs.nixlore.dev>
References: <338193@nixpkgs.nixlore.dev> <338193.rc1817979722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338193#discussion_r1818039403
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
> @@ -54,16 +56,16 @@ import ./make-test-python.nix (
> [...]
>      assert "scheduler is running" in client.succeed("lpstat -r")
>  
>      with subtest("UNIX socket is used for connections"):
>          assert "/var/run/cups/cups.sock" in client.succeed("lpstat -H")
>  
>      with subtest("HTTP server is available too"):
> -        client.succeed("curl --fail http://localhost:631/")
> +        ${pkgs.lib.optionalString listenTcp ''client.succeed("curl --fail http://localhost:631/")''}

Done.  However, that requires to `inherit (pkgs) lib;` before.
