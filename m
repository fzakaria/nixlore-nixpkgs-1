From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sat, 17 May 2025 16:20:45 +0000
Message-ID: <361155.rc2094159624@nixpkgs.nixlore.dev>
In-Reply-To: <361155.rc2094139262@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.rc2094139262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r2094159624
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unrar2-cffi/default.nix b/pkgs/development/python-modules/unrar2-cffi/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # Tests fail with: ModuleNotFoundError: No module named 'unrar.cffi._unrarlib'
> +  doCheck = false;

Somehow, that manages to cause a segfault: `/nix/store/cfw9aynxyv7s5qq35g8zqw1m34z2zfgl-pytest-check-hook/nix-support/setup-hook: line 23:   343 Segmentation fault      (core dumped) /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"`
