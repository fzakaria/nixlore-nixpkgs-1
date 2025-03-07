From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 07 Mar 2025 11:41:16 +0000
Message-ID: <370444.rc1984920868@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1984920868
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +              echo 'generator ${gen.name} failed to generate ${file.name}'
> +              exit 1
> +            fi
> +          '') (lib.attrValues gen.files)}
> +
> +          # move the files to the correct location
> +          ${lib.concatMapStringsSep "\n" (file: ''
> +            OUT_FILE="$OUT_DIR"/${if file.secret then "secret" else "public"}/${file.generator}/${file.name}

Can we somehow reuse `vars.settings.fileModule` here? I see how we do want `OUT_DIR` to be overridable, but reconstructing this path it multiple times feels wrong to me.
