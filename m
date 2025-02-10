From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Mon, 10 Feb 2025 20:37:23 +0000
Message-ID: <380987.rc1949846006@nixpkgs.nixlore.dev>
In-Reply-To: <380987.patch.ac9cc5a39ae5@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev> <380987.patch.ac9cc5a39ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987#discussion_r1949846006
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
> @@ -56,13 +56,6 @@ let
> [...]
> -        # 127.0.0.2 should resolve back to the FQDN and hostname:
> -        fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
> -        assert (
> -            fqdn_and_host_name
> -            == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
> -        )
> -
>          assert "${fqdn}" == machine.succeed("getent hosts ${hostName} | awk '{print $2}'").strip()

It's questionable whether this line should remain. The only reason why this works is that the testing framework's base configuration includes an `extraHosts` setting that includes this machine's FQDN:

https://github.com/NixOS/nixpkgs/blob/c086623a9d504d4b6160398f92e6daa91cc60426/nixos/lib/testing/network.nix#L89-L110

So this is just testing the test framework itself, and not really the network configuration for regular hosts.
