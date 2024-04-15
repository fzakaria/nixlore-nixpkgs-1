From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gitui:_0.25.2_=E2=86=92_0.26.1?=
Date: Mon, 15 Apr 2024 11:29:25 +0000
Message-ID: <304225.rc1565627075@nixpkgs.nixlore.dev>
In-Reply-To: <304225.patch.bd6629301036@nixpkgs.nixlore.dev>
References: <304225@nixpkgs.nixlore.dev> <304225.patch.bd6629301036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304225#discussion_r1565627075
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
> @@ -6,44 +6,53 @@
> [...]
> +    rm .cargo/config
>  
> +    # build script tries to get version information from git
> +    rm build.rs
> +    sed -i '/build = "build\.rs"/d' Cargo.toml
> +  '';
> +
> +  GITUI_BUILD_NAME = version;

Might be nice to move this below line 36 where `OPENSSL_NO_VENDOR` is set
