From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Sun, 21 Jan 2024 05:36:07 +0000
Message-ID: <279936.rc1460721751@nixpkgs.nixlore.dev>
In-Reply-To: <279936.patch.9062c56a9158@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.patch.9062c56a9158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1460721751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet-runtime/default.nix b/pkgs/development/python-modules/flet-runtime/default.nix
> @@ -10,14 +10,20 @@
> [...]
> +    cat <<EOF > src/flet_runtime/_setup_runtime.py
> +    import os
> +    if 'FLET_VIEW_PATH' not in os.environ:
> +      os.environ["FLET_VIEW_PATH"] = "${flet-client-flutter}/bin"
> +    EOF
> +
> +    echo -e "import flet_runtime._setup_runtime\n$(cat src/flet_runtime/__init__.py)" > src/flet_runtime/__init__.py
> +  '';

I think an actual patch might make this easier to read, i.e. using `patches`.
