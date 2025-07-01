From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paisa: init at 0.7.3
Date: Tue, 01 Jul 2025 16:07:51 +0000
Message-ID: <421235.rc2178009590@nixpkgs.nixlore.dev>
In-Reply-To: <421235.patch.a5531469e5d8@nixpkgs.nixlore.dev>
References: <421235@nixpkgs.nixlore.dev> <421235.patch.a5531469e5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421235#discussion_r2178009590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    ];
> +
> +    nativeBuildInputs = [
> +      # building node-canvas with node-gyp will fail if using a newer python
> +      # version:
> +      # File "/build/source/node_modules/node-gyp/gyp/gyp_main.py", line 42, in
> +      # <module> npm error ModuleNotFoundError: No module named 'distutils'
> +      python311

```suggestion
      (python3.withPackages (ps: with ps; [ distutils ]))
```
that should work
