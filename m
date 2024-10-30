From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: cudaPackages.hasCudaObjects: init
Date: Wed, 30 Oct 2024 13:48:36 +0000
Message-ID: <351679.rc1822681084@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679#discussion_r1822681084
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/test-any-cuda-object/default.nix b/pkgs/development/cuda-modules/test-any-cuda-object/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      if [[ $? -eq 0 ]] && ! grep <<<"$cuobjdump_output" -q "does not contain device code"; then
> +        echo "found file with cuda device code: $1"
> +        touch $out
> +      fi
> +    '
> +
> +    for package_output in "''${package_outputs[@]}"; do
> +      fd --no-ignore --hidden --type x . "$package_output" -x bash -c "$cuobjdump_test_script" -- || true

I'd rather we stick to `find` for setup hooks. Also `-x bash`, idk. For one thing, we could move `cuobjdump_test_script` into a a separate `writeShelLScript` that we could actually run outside the sandbox

EDIT: But we can still merge the 1st iteration as it is
