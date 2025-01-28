From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 28 Jan 2025 00:48:32 +0000
Message-ID: <370444.rc1931379454@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1931379454
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +          # move the files to the correct location
> +          ${lib.concatMapStringsSep "\n" (file: ''
> +            OUT_FILE="$OUT_DIR"/${if file.secret then "secret" else "public"}/${file.generator}/${file.name}
> +            mkdir -p "$(dirname "$OUT_FILE")"
> +            mv "$out"/'${file.name}' "$OUT_FILE"
> +          '') (lib.attrValues gen.files)}
> +          rm -rf "$out"

nit: This is unnecessary because of the `trap 'rm -rf $out' EXIT` up above, right?
