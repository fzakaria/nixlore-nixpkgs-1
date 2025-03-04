From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Tue, 04 Mar 2025 16:23:24 +0000
Message-ID: <375846.rc1979794438@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1979794438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rundeck.nix b/nixos/tests/rundeck.nix
> @@ -0,0 +1,122 @@
> [...]
> +      server.wait_until_succeeds("curl -s http://server:4440 | grep -q Rundeck")
> +
> +      server.succeed("getent passwd rundeck")
> +      server.succeed("getent group rundeck")
> +
> +      server.succeed("stat -c '%U:%G' /var/lib/rundeck | grep -q 'rundeck:rundeck'")
> +
> +      server.succeed("test -f /var/lib/rundeck/.ssh/id_rsa")

Why not ed25519?
