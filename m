From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflr5: use fetchsvn instead of fetchzip
Date: Wed, 20 Dec 2023 21:12:33 +0000
Message-ID: <275710.rc1433188692@nixpkgs.nixlore.dev>
In-Reply-To: <275710.patch.9eb6350536a1@nixpkgs.nixlore.dev>
References: <275710@nixpkgs.nixlore.dev> <275710.patch.9eb6350536a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275710#discussion_r1433188692
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/xflr5/default.nix b/pkgs/applications/science/physics/xflr5/default.nix
> @@ -1,11 +1,14 @@
> [...]
> -    sha256 = "sha256-voWnXiBo7+kBPiZLVpSiXyBsYJv/Phd3noA81SQ5Vtw=";
> +
> +  sourceRoot = "${src.name}/xflr5";
> +  src = fetchsvn {
> +    url = "https://svn.code.sf.net/p/xflr5/code/trunk";
> +    rev = "1480";
> +    sha256 = "sha256-Uj6R15OT5i5tAJEYWqyFyN5Z51Wz5RjO26mWC3Y6QAI=";
>    };

```suggestion

  src = fetchsvn {
    url = "https://svn.code.sf.net/p/xflr5/code/trunk";
    rev = "1480";
    hash = "sha256-Uj6R15OT5i5tAJEYWqyFyN5Z51Wz5RjO26mWC3Y6QAI=";
  };

  sourceRoot = "${src.name}/xflr5";
```
