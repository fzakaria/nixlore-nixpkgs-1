From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasabibackend: 2.0.2.1 -> 2.3.1
Date: Mon, 02 Dec 2024 21:55:05 +0000
Message-ID: <361232.rc1866676085@nixpkgs.nixlore.dev>
In-Reply-To: <361232.patch.eb08f2e5cd19@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev> <361232.patch.eb08f2e5cd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232#discussion_r1866676085
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wasabibackend.nix b/nixos/tests/wasabibackend.nix
> @@ -30,9 +30,5 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>      machine.wait_until_succeeds(
>          "grep 'Wasabi Backend started' /var/lib/wasabibackend/.walletwasabi/backend/Logs.txt"
>      )
> -    machine.sleep(5)
> -    machine.succeed(
> -        "grep 'Config is successfully initialized' /var/lib/wasabibackend/.walletwasabi/backend/Logs.txt"
> -    )

The reason for removing this is it got [removed](https://github.com/WalletWasabi/WalletWasabi/commit/e95b4ff59350d1cf93e0c2c110147e52af63c0bb#diff-31196a68c736e40a684b93e1a203403138baa976bf518d3db4884ffd4ca3e9a6L29) upstream and I haven't found a replacement.
