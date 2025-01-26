From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 11:13:02 +0000
Message-ID: <370444.rc1929721362@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.63a67a435a51@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.63a67a435a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929721362
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vars.nix b/nixos/tests/vars.nix
> @@ -0,0 +1,115 @@
> [...]
> +          env={
> +            "OUT_DIR": "./vars",
> +          },
> +        )
> +
> +        # Function to check for expected outputs and send corresponding texts
> +
> +        def interact_with_process(process, interactions):

I'm not in love with this implementation: if something goes wrong, it'll busy wait (calling `process.stdout.readline()` and getting empty string over and over again) forever (or until whatever timeouts are enforced by nixosTests and/or hydra CI).

We could fix that, but IMO, this would be cleaner if implemented with `pexpect`. I understand that that would be a little tricky because right now I think it's pretty opaque what order the prompts occur in. See my comment above proposing that we add a knob for developers to have control over the ordering. (A nice side effect of that is that it would allow this test to be written cleanly with `pexpect`).
