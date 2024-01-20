From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 00:51:27 +0000
Message-ID: <282133.rc1460099506@nixpkgs.nixlore.dev>
In-Reply-To: <282133.r1834137761@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.r1834137761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460099506
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/fastcap/default.nix b/pkgs/applications/science/physics/fastcap/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./patches/fastcap-mulGlobal.patch
> +    ./patches/fastcap-mulSetup.patch
> +  ];
> +
> +  buildInputs = [ ghostscript texlive ];

I suppose these are only needed during build time, to build the documentation?

```suggestion
  nativeBuildInputs = [
    ghostscript
    texlive
  ];
```
