From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Thu, 19 Oct 2023 16:29:36 +0000
Message-ID: <261704.rc1365825275@nixpkgs.nixlore.dev>
In-Reply-To: <261704.rc1363042896@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.rc1363042896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1365825275
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dublin-traceroute.nix b/nixos/tests/dublin-traceroute.nix
> @@ -0,0 +1,62 @@
> [...]
> +      router.start()
> +      server.start()
> +
> +      server.wait_for_unit("network.target")
> +      router.wait_for_unit("network.target")
> +      client.wait_for_unit("network.target")
> +
> +      client.succeed("sudo -u alice dublin-traceroute server")

Ah, I was looking at the old diff. Feel free to just mark this comment as resolved
