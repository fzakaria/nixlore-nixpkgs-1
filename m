From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codeium-nvim: use the correct version of codeium
Date: Wed, 03 Jan 2024 22:34:03 +0000
Message-ID: <278495.rc1441046215@nixpkgs.nixlore.dev>
In-Reply-To: <278495.patch.1da1b52b0fe3@nixpkgs.nixlore.dev>
References: <278495@nixpkgs.nixlore.dev> <278495.patch.1da1b52b0fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278495#discussion_r1441046215
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -315,17 +315,78 @@
> [...]
> +    checkPhase = ''
> +      runHook preCheck
> +
> +      expected_codeium_version=$(cat lua/codeium/versions.json | jq -r '.version')
> +      actual_codeium_version=$(${codeium'}/bin/codeium_language_server --version)
> +
> +      expected_codeium_stamp=$(cat lua/codeium/versions.json | jq -r '.stamp')
> +      actual_codeium_stamp=$(${codeium'}/bin/codeium_language_server --stamp | grep STABLE_BUILD_SCM_REVISION | awk '{print $NF}')

i feel like `codeium_language_server --stamp | grep STABLE_BUILD_SCM_REVISION | cut -d' ' -f2 ` would be clearer but maybe because I generally dont use awk. If cut is not available in stdenv, let's keep awk
