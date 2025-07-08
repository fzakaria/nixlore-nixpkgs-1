From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Tue, 08 Jul 2025 22:43:06 +0000
Message-ID: <421560.rc2193554362@nixpkgs.nixlore.dev>
In-Reply-To: <421560.rc2193443585@nixpkgs.nixlore.dev>
References: <421560@nixpkgs.nixlore.dev> <421560.rc2193443585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421560#discussion_r2193554362
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "pyqt6"
> +    "rectangle-packer"
> +    "lxml"
> +  ];
> +
> +  pythonRemoveDeps = [ "pyqt6-qt6" ];
> +
> +  pythonImportsCheck = [ "beeref" ];

Well, yes, but not with `buildPython{Package,Application}` where `checkPhase` and `installCheckPhase` are mapped together.
So, you have to use `nativeCheckInputs` here.
