From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Tue, 13 May 2025 15:48:03 +0000
Message-ID: <406638.rc2087148315@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2087148315
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -1,22 +1,389 @@
> [...]
> +    "dev"
> +    "boot"
> +  ];
> +
> +  src = fetchgit {
> +    url = "https://xenbits.xenproject.org/git-http/xen.git";
> +    tag = "RELEASE-${finalAttrs.version}";
> +    hash = "sha256-s0eCBCd6ybl+kLtXCC6E1sk++w7txXn/B/Cg5acQFfY=";

Shouldn't `hash` also be moved to attrs?

We can't override version without needing to override src, so using `finalAttrs.version` in tag feels wrong.
