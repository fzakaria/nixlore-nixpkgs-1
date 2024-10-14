From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add post-1.5.0 commits
Date: Mon, 14 Oct 2024 22:31:49 +0000
Message-ID: <345713.rc1800196445@nixpkgs.nixlore.dev>
In-Reply-To: <345713.patch.787e3e6fdbae@nixpkgs.nixlore.dev>
References: <345713@nixpkgs.nixlore.dev> <345713.patch.787e3e6fdbae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345713#discussion_r1800196445
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -1,32 +1,69 @@
> [...]
> +    pkg-config
> +    perl
> +  ] ++ lib.optionals withCyrusSaslXoauth2 [ makeWrapper ];
> +  buildInputs =
> +    with perl538Packages;
> +    [
> +      TimeDate
> +    ]

I'd just use `buildInputs = [ perl538Packages.TimeDate other-packages ];`.
