From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] taisei: 1.3.2 -> 1.4.2; modernize; add myself as maintainer
Date: Mon, 04 Nov 2024 22:54:45 +0000
Message-ID: <353696.rc1828502607@nixpkgs.nixlore.dev>
In-Reply-To: <353696.rc1828486571@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev> <353696.rc1828486571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696#discussion_r1828502607
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonBool "b_lto" false)
> +    (lib.mesonEnable "install_macos_bundle" false)
> +    (lib.mesonEnable "install_relocatable" false)
> +    (lib.mesonEnable "shader_transpiler" false)
> +  ];

I have a local VM set up to test darwin stuff, but before that I just used to rely on OfBorg results (though that might be a bit too much waiting).

I'll check if everything's working for this PR.

If things break on darwin in the future, you can just mark the package as broken again if you don't want to bother with it.
