From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper1-gpl: init at 1.3.0
Date: Tue, 15 Jul 2025 17:03:08 +0000
Message-ID: <425484.rc2208057334@nixpkgs.nixlore.dev>
In-Reply-To: <425484.patch.642a77f88ef0@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev> <425484.patch.642a77f88ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484#discussion_r2208057334
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piper1-gpl/package.nix b/pkgs/by-name/pi/piper1-gpl/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  dependencies = [
> +    sonic
> +    python3.pkgs.onnxruntime
> +  ];
> +
> +  pythonImportsCheck = [
> +    "piper"
> +  ];

I'm not 100% sure if `mkPythonApplication` doesen't run this anyways, but it could definitely be. `mkPythonDerivation` does have it, but for `mkPythonApplication` the wiki is not [quite clear](https://nixos.org/manual/nixpkgs/stable/#buildpythonapplication-function).
