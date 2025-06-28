From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 12:30:27 +0000
Message-ID: <420675.rc2173229224@nixpkgs.nixlore.dev>
In-Reply-To: <420675.rc2173097042@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev> <420675.rc2173097042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#discussion_r2173229224
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -7,30 +7,31 @@
> [...]
> +
>    cargoHash = "sha256-UbqKfQxut+76yB9F1gT8FEapbX/kHvaShltHpWUdhgc=";
>  
>    nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
> -  cargoBuildFlags = [ "--package nu_plugin_hcl" ];
> +
> +  # there are no tests
> +  doCheck = false;

Just following https://github.com/NixOS/nixpkgs/blob/d85e3b87ffdc6e879499e54599a9d606b90955ce/doc/languages-frameworks/rust.section.md#disabling-package-tests-disabling-package-tests here:

> If no tests exist -- the checkPhase should be explicitly disabled to skip unnecessary build steps to speed up the build
