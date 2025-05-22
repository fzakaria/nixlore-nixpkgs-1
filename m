From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: fix --version output
Date: Thu, 22 May 2025 05:07:31 +0000
Message-ID: <409621.rc2101638686@nixpkgs.nixlore.dev>
In-Reply-To: <409621.patch.ba7e1d75dd3f@nixpkgs.nixlore.dev>
References: <409621@nixpkgs.nixlore.dev> <409621.patch.ba7e1d75dd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409621#discussion_r2101638686
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -65,7 +65,12 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-xFVMWX3q3za1w8v58Eysk6vclPd4qpCuQMjMcwwHoh0=";
>    };
>  
> +  env.GIT_VERSION = version;
> +
>    postPatch = ''
> +    # Set the correct version, e.g. for `pagefind --version`

Please add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook to catch this
