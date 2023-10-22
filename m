From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:43:13 +0000
Message-ID: <262347.rc1367966868@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367966868
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +        assert (
> +            "2"
> +            == machine.succeed("incus exec container grep -- -c ^processor /proc/cpuinfo").strip()
> +        )
> +
> +        ## ------------- ##
> +        ## limits.memory ##

These headers seem to indicate that these assertions should be organized into different logical sections. Maybe putting them into each their own subtest would be a better way of doing this?
