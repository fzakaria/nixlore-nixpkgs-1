From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: Fix reference to non-existing attribute
Date: Sun, 27 Apr 2025 08:40:57 +0000
Message-ID: <402226.rc2062564759@nixpkgs.nixlore.dev>
In-Reply-To: <402226.rc2062561191@nixpkgs.nixlore.dev>
References: <402226@nixpkgs.nixlore.dev> <402226.rc2062561191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402226#discussion_r2062564759
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tzupdate/default.nix b/nixos/tests/tzupdate/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +    nodes.machine = {
> +      services.tzupdate.enable = true;
> +    };
> +
> +    testScript = ''
> +      start_all()
> +      machine.wait_for_unit("multi-user.target")

Well, that's quite unfortunate. I guess we can figure out what URL or IP address `tzupdate` is talking to and have a simple local server that returns the message `tzupdate` expects mapped to that address on the hosts file.

Still, not something we should do now, but maybe add a #TODO comment so someone else can pick it up in the future.
