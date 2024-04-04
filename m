From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nftables: split python package from main
Date: Thu, 04 Apr 2024 17:59:02 +0000
Message-ID: <276123.rc1552182146@nixpkgs.nixlore.dev>
In-Reply-To: <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev> <276123.patch.9b8156b4a44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123#discussion_r1552182146
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace "py/src/nftables.py" \
> +      --subst-var-by "out" "${nftables}"
> +  '';
> +
> +  preConfigure = ''
> +    cd py

I believe this is what `setSourceRoot` is for:

```nix
setSourceRoot = "sourceRoot=$(echo */py)";
```
