From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 11:31:36 +0000
Message-ID: <370444.rc1929724633@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929724633
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +          # prompts
> +          prompts=$(mktemp -d)
> +          trap 'rm -rf $prompts' EXIT
> +          export prompts
> +          mkdir -p "$prompts"
> +          ${lib.concatMapStringsSep "\n" (prompt: ''
> +            echo ${lib.escapeShellArg prompt.description}
> +            ${promptCmd.${prompt.type}}

This API smells a bit weird to me: if I'm reading this correctly, we expect `promptCmd` to be a snippet of shell code that writes to a `$prompt_value` variable. Why not make it some command that prints a result to stdout (and exits non zero if something went wrong)?
