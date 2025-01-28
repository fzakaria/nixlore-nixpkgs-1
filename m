From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 28 Jan 2025 00:39:49 +0000
Message-ID: <370444.rc1931372014@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1931372014
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +          export prompts
> +          mkdir -p "$prompts"
> +          ${lib.concatMapStringsSep "\n" (prompt: ''
> +            echo ${lib.escapeShellArg prompt.description}
> +            ${promptCmd.${prompt.type}}
> +            echo -n "$prompt_value" > "$prompts"/${prompt.name}
> +          '') (lib.attrValues gen.prompts)}
> +          echo "Generating vars for ${gen.name}"

Does this need shell escaping? Could `gen.name` contain a double quote? I think so.
