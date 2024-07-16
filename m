From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pysolfc: 2.21.0 -> 3.0.0
Date: Tue, 16 Jul 2024 17:51:17 +0000
Message-ID: <326917.rc1679822317@nixpkgs.nixlore.dev>
In-Reply-To: <326917.rc1677165562@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev> <326917.rc1677165562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917#discussion_r1679822317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    postPatch = ''
> +      desktop-file-edit \
> +        --set-key Icon \
> +        --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
> +    '';
> +
> +    preBuild = ''
> +      export OLD_PYTHONPATH=''${PYTHONPATH}

Well, you need to use it when you do advanced things with variables and if they contain certain characters. Quoting is usually more important but since the content is expected and trust worthy we don't need to worry as much.
