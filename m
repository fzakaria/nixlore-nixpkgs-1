From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govers: migrate to buildGoModule
Date: Mon, 10 Jun 2024 13:49:12 +0000
Message-ID: <318229.rc1633287666@nixpkgs.nixlore.dev>
In-Reply-To: <318229.patch.66ec7f718ad9@nixpkgs.nixlore.dev>
References: <318229@nixpkgs.nixlore.dev> <318229.patch.66ec7f718ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318229#discussion_r1633287666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/govers/package.nix b/pkgs/by-name/go/govers/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  src = fetchFromGitHub {
> +    owner = "rogpeppe";
> +    repo = "govers";
> +    rev = "77fd787551fc5e7ae30696e009e334d52d2d3a43";
> +    sha256 = "sha256-lpc8wFKAB+A8mBm9q3qNzTM8ktFS1MYdIvZVFP0eiIs=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "rogpeppe";
    repo = "govers";
    rev = "77fd787551fc5e7ae30696e009e334d52d2d3a43";
    sha256 = "sha256-lpc8wFKAB+A8mBm9q3qNzTM8ktFS1MYdIvZVFP0eiIs=";
  };

  vendorHash = null;

  postPatch = ''
    go mod init github.com/rogpeppe/govers
  '';
```
