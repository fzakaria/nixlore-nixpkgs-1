From: "narang99" <narang99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sat, 18 Nov 2023 14:32:17 +0000
Message-ID: <267048.rc1398218752@nixpkgs.nixlore.dev>
In-Reply-To: <267048.rc1398002190@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.rc1398002190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1398218752
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -60,9 +58,9 @@ pub fn check_values(
>          attrs_file_path.display()
>      ))?;
>  
> +    let expr_path = std::env::var("NIX_CHECK_BY_NAME_EXPR_PATH")?;

Was confused about this, I thought we wanted to link it during compile time and keep everything in the store? We want to link it and still keep it outside store?

Im assuming it's to make development easy, but isn't it cleaner to do nix test or something for development?
