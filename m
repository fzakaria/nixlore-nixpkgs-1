From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Wed, 31 Jan 2024 12:50:13 +0000
Message-ID: <279936.rc1472778165@nixpkgs.nixlore.dev>
In-Reply-To: <279936.rc1460721751@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.rc1460721751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1472778165
X-GitHub-Login: lucasew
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

I did an auxiliar file + `substitute`

No inline code, but I had to make sure that the import is the first line
