From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 11:01:00 +0000
Message-ID: <370444.rc1929719348@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.63a67a435a51@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.63a67a435a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929719348
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vars.nix b/nixos/tests/vars.nix
> @@ -0,0 +1,115 @@
> [...]
> +        # Interact with the process
> +        interact_with_process(process, interactions)
> +
> +        # Wait for the process to complete
> +        process.wait()
> +
> +        vars_folder = Path("vars")
> +        print(list(vars_folder.glob("*")))

How about changing this to a `**/*`, and asserting on the full output? That would make this a stricter, more self-documenting test, and would allow us to remove the `assert` below.
