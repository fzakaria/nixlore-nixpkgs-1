From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.10.0 -> 1.11.4
Date: Sat, 29 Mar 2025 22:15:06 +0000
Message-ID: <383013.rc2019990628@nixpkgs.nixlore.dev>
In-Reply-To: <383013.patch.547cbe705fb1@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev> <383013.patch.547cbe705fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013#discussion_r2019990628
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix
> @@ -17,48 +17,47 @@ let
> [...]
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-7tGX8wt2bb1segoWbBEBwZbznOaAiAyh9i/JC5FKUBU=";
> +  cargoHash = "sha256-Nh4YesgWa1JR8tLfrIRps9TBdsAfilXu6G2/kB08co8=";
> 
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ lldb ];
> +  # Environment variables, based on <https://github.com/vadimcn/codelldb/blob/master/cargo_config.unix.toml>
> +  # The LLDB_* variables are used in adapter/lldb/build.rs.
> +  "CC_${LLVM_TRIPLE}" = "${stdenv.cc}/bin/cc";

My guess is that these envs must be passed with llvm's stdenv. Try to change `libcxxStdenv` above and have a play w/o these ones. Let me know about the result you get afterwards.
