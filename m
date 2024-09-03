From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 16:11:50 +0000
Message-ID: <339281.rc1742332805@nixpkgs.nixlore.dev>
In-Reply-To: <339281.patch.f633cc416e30@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev> <339281.patch.f633cc416e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#discussion_r1742332805
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -22,19 +22,20 @@ cargoSetupPostUnpackHook() {
>          mkdir .cargo
>      fi
>  
> -    config="$cargoDepsCopy/.cargo/config";
> +    config="$cargoDepsCopy/.cargo/config.toml";

I think this `;` is redundant too.
