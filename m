From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Fri, 04 Jul 2025 14:53:19 +0000
Message-ID: <419116.rc2185570390@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.66e4f8beb10b@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.66e4f8beb10b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2185570390
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +          (fetchpatch {
> +            # utest: Improve filtering of output sugar for Python 3.13+
> +            name = "python3.13-support.patch";
> +            url = "https://github.com/robotframework/robotframework/commit/921e352556dc8538b72de1e693e2a244d420a26d.patch";
> +            hash = "sha256-aSaror26x4kVkLVetPEbrJG4H1zstHsNWqmwqOys3zo=";
> +          })
> +        ];
> +      }))

I think we will probably need to create a separate delegation where we can include both in the source and binary builds.
