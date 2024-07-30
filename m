From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Tue, 30 Jul 2024 18:31:03 +0000
Message-ID: <296691.rc1697402457@nixpkgs.nixlore.dev>
In-Reply-To: <296691.patch.a8038698d3fc@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev> <296691.patch.a8038698d3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#discussion_r1697402457
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -190,6 +197,13 @@ import ./make-test-python.nix (
> [...]
>  
>        )
> +
> +      # test that the inhibit option is working
> +      server.systemctl("start --no-block restic-backups-inhibit-test.service")
> +      server.wait_until_succeeds(
> +          "systemd-inhibit --no-legend --no-pager | grep -q restic",
> +          5

Wondering if a 5 second timeout is too low for hydra.nixos.org.

I suppose we will see how it goes and can create a follow-up PR if needed :)
