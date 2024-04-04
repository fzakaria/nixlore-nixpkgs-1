From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nftables: split python package from main
Date: Thu, 04 Apr 2024 17:57:34 +0000
Message-ID: <276123.rc1552180520@nixpkgs.nixlore.dev>
In-Reply-To: <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev> <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123#discussion_r1552180520
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
> @@ -0,0 +1,26 @@
> [...]
> +, buildPythonPackage
> +, setuptools
> +, nftables
> +}:
> +
> +buildPythonPackage {
> +  pname = "nftables";
> +  inherit (nftables) version src meta;

You can't just inherit `meta` because you'll get `meta.mainProgram`, which isn't correct for the Python package. Instead I did

```nix
  meta = {
    inherit (nftables.meta) description homepage license platforms maintainers;
  };
```
