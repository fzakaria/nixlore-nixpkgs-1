From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 14:08:08 +0000
Message-ID: <397658.rc2073523091@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073523091
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +  patches = [
> +    ./0001-gui-override-Qt6-libexec-path.patch
> +  ];
> +
> +  postPatch =
> +    ''
> +      substitute ${./libraries.py} ./src/fmpy/sundials/libraries.py \
> +          --subst-var-by cvode ${cvode}

Could you please use `fmpy.passthru.cvode` here? This way, people will be able to override the `cvode` build much easily.
