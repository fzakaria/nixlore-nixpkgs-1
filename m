From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kulala-fmt: 1.4.0 -> 2.10.0
Date: Fri, 23 May 2025 12:11:05 +0000
Message-ID: <391575.rc2104459204@nixpkgs.nixlore.dev>
In-Reply-To: <391575.patch.cb9e77237352@nixpkgs.nixlore.dev>
References: <391575@nixpkgs.nixlore.dev> <391575.patch.cb9e77237352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391575#discussion_r2104459204
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
> @@ -1,29 +1,33 @@
> [...]
> -    hash = "sha256-yq7DMrt+g5wM/tynI7Cf6MBJs/d+fP3IppndKnTJMTw=";
> +    tag = "v${version}";
> +    hash = "sha256-ICxuNVFHMP8qjOMvWSuestsLWBU3bDVMd1D2TCaugNA=";
>    };
>  
> -  vendorHash = "sha256-GazDEm/qv0nh8vYT+Tf0n4QDGHlcYtbMIj5rlZBvpKo=";
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

Upstream [includes bun.lock](https://github.com/mistweaverco/kulala-fmt/blob/v2.10.0/bun.lock), can't we use it until resolving https://github.com/NixOS/nixpkgs/issues/335534?
https://github.com/NixOS/nixpkgs/blob/affb6b1b6556ee12b94330057a88f8fc344496ff/pkgs/by-name/he/helix-gpt/package.nix#L27

https://github.com/NixOS/nixpkgs/blob/bab385dd73ec557b1c5af0536a78963f1a6175aa/doc/languages-frameworks/javascript.section.md?plain=1#L39-L58
