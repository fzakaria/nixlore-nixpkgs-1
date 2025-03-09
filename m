From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: init at 0.6.6
Date: Sun, 09 Mar 2025 22:38:19 +0000
Message-ID: <388519.rc1986437759@nixpkgs.nixlore.dev>
In-Reply-To: <388519.rc1986433041@nixpkgs.nixlore.dev>
References: <388519@nixpkgs.nixlore.dev> <388519.rc1986433041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388519#discussion_r1986437759
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +}:
> +
> +buildPythonPackage {
> +  pname = "uv-build";
> +  pyproject = true;
> +
> +  inherit (pkgs.uv)

Alternatively, it is possible to change this in `pkgs/top-level/python-packages.nix`:

```nix
uv-build = callPackage ../development/python-modules/uv-build { 
  inherit (pkgs) uv;
};
```

This seems to be most commonly practiced when the Python package has the same name as the `pkgs` entry it needs, which is not the case here, so I decided against it.
