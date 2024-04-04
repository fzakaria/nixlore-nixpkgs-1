From: "alaviss" <alaviss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nftables: split python package from main
Date: Thu, 04 Apr 2024 18:13:34 +0000
Message-ID: <276123.rc1552204771@nixpkgs.nixlore.dev>
In-Reply-To: <276123.rc1552181666@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev> <276123.rc1552181666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123#discussion_r1552204771
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
> @@ -0,0 +1,26 @@
> [...]
> +, nftables
> +}:
> +
> +buildPythonPackage {
> +  pname = "nftables";
> +  inherit (nftables) version src meta;
> +
> +  patches = [ ./fix-py-libnftables.patch ];

`--replace` is silent when it fails, a patch will fail to apply if this ever change.
