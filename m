From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 18:40:09 +0000
Message-ID: <403098.rc2069251473@nixpkgs.nixlore.dev>
In-Reply-To: <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev> <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#discussion_r2069251473
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsupermesh/default.nix b/pkgs/development/python-modules/libsupermesh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "firedrakeproject";
> +    repo = "libsupermesh";
> +    tag = "v${version}";
> +    hash = "sha256-RKBi89bUhkbRATaSB8629D+/NeYE3YNDIMEGzSK8z04=";
> +  };

To emphasize that they are tied together
```suggestion
  inherit (pkgs.libsupermesh) pname version src;
  pyproject = true;
```
