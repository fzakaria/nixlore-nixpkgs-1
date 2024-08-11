From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castor: 0.14.0 -> 0.17.1
Date: Sun, 11 Aug 2024 18:43:58 +0000
Message-ID: <332192.rc1713038173@nixpkgs.nixlore.dev>
In-Reply-To: <332192.rc1703139730@nixpkgs.nixlore.dev>
References: <332192@nixpkgs.nixlore.dev> <332192.rc1703139730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332192#discussion_r1713038173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
> @@ -10,28 +9,23 @@
> [...]
> -
> -  vendorHash = "sha256-HfEjwlkozeuT4LDnYwiCu7T0spcf4GLhkd7Kc1VRnro=";
> +  vendorHash = "sha256-E2NMWuUQXQ96NbKrcFnFGlxWR0tkd56MXk1bCL0N/sE=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  postPatch = ''
> +    patchShebangs bin/castor

Nothing PHP-specific. `<($out/bin/castor completion bash)` runs the command, [redirects the output](https://www.gnu.org/software/bash/manual/html_node/Process-Substitution.html) to a file descriptor, and returns path to the file descriptor.

Since the command is run in `postInstall` hook, `patchShebangsAuto` has not been executed yet (it runs in `fixupPhase`), so `$out/bin/castor` still has a shebang that does not exist in the sandbox and will fail to execute.

When the command fails to execute, the output will be empty. https://github.com/NixOS/nixpkgs/pull/289517 now throws an error in such case to catch the completions being broken.

---

Running `patchShebangs` manually earlier is a reasonable solution. Though you should pass it `--host` flag so that continues to use correct (host) `PATH` when `strictDeps` are enabled.

I would also move it to `postInstall` since the patching is not really needed before then.
