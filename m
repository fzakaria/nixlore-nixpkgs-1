From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 07 Mar 2025 11:23:20 +0000
Message-ID: <370444.rc1984899684@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1931372014@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1931372014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1984899684
X-GitHub-Login: 4z3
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

Not double quotes as currently all `name`s have the type `lib.types.strMatching "[a-zA-Z0-9:_\\.-]*"`, but ending a `name` with `\` would break this line. Quoting using `'` would alleviate this, but for robustness sake, escaping most injected values seems preferable to me.
