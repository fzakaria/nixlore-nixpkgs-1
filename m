From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Sun, 21 Jul 2024 02:58:18 +0000
Message-ID: <328812.rc1685625043@nixpkgs.nixlore.dev>
In-Reply-To: <328812.patch.71182584854e@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev> <328812.patch.71182584854e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812#discussion_r1685625043
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-portforward-interface.nix b/nixos/tests/containers-portforward-interface.nix
> @@ -0,0 +1,72 @@
> [...]
> +      # Since "start" returns after the container has reached
> +      # multi-user.target, we should now be able to access it.
> +      # ip = machine.succeed("nixos-container show-ip webserver").strip()
> +      machine.succeed("ping -n -c1 ${hostIp}")
> +      machine.fail("curl --fail --connect-timeout 2 http://${hostIp}:${toString hostPort}/ > /dev/null")
> +      
> +      # This should pass and works outside tests
> +      machine.succeed("curl --fail http://192.168.0.1:${toString hostPort}/ > /dev/null")

Can someone point me in the right direction for getting this test to work? It's the only part I'm struggling with.

I think I'd need to bring both interfaces up with the correct IPs for it to work but I'm unsure how to do that in the test
