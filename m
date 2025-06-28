From: "aftix" <aftix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 02:56:47 +0000
Message-ID: <420675.rc2173097042@nixpkgs.nixlore.dev>
In-Reply-To: <420675.patch.94b1ae52c486@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev> <420675.patch.94b1ae52c486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#discussion_r2173097042
X-GitHub-Login: aftix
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

Is this needed? Upstream might add tests in the future which will then be ignored until someone stumbles upon on this line.
