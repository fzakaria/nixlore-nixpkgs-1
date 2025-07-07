From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 07 Jul 2025 15:07:21 +0000
Message-ID: <402198.rc2190361055@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2190346767@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2190346767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2190361055
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -239,6 +239,8 @@ lib.makeOverridable (
>  
>          RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
>  
> +        BINDGEN_EXTRA_CLANG_ARGS = "-Qunused-arguments";

I don't remember but I do know that it made things not work. Check the discussions here.
