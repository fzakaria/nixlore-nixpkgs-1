From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Tue, 02 Apr 2024 10:06:02 +0000
Message-ID: <292472.rc1547546432@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1543899085@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1543899085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1547546432
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -0,0 +1,169 @@
> [...]
> +        start_all()
> +        router.wait_for_unit("network-online.target")
> +        dynamic.wait_for_unit("NetworkManager.service")
> +        static.wait_for_unit("NetworkManager.service")
> +
> +        dynamic.wait_until_succeeds("cat /etc/resolv.conf | grep -q '192.168.1.1'")
> +        static.wait_until_succeeds("cat /etc/resolv.conf | grep -q '10.10.10.10'")
> +        static.wait_until_fails("cat /etc/resolv.conf | grep -q '192.168.1.1'")

Uhm sure we can also add a test case for checking if dns actually works. This test case was born out of #291868 which motivated me to write NM tests because I really did not want to manually test stuff every time someone opens a issue related to the NM module.
