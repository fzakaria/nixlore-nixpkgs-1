From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Tue, 04 Mar 2025 21:24:36 +0000
Message-ID: <375846.rc1980254731@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc1979794438@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc1979794438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1980254731
X-GitHub-Login: liberodark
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

This is done on purpose for compatibility reasons.
