From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: expose runtimeDeps
Date: Sun, 29 Dec 2024 00:42:24 +0000
Message-ID: <368950.rc1899042095@nixpkgs.nixlore.dev>
In-Reply-To: <368950.patch.3da0a55c9ffc@nixpkgs.nixlore.dev>
References: <368950@nixpkgs.nixlore.dev> <368950.patch.3da0a55c9ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368950#discussion_r1899042095
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -124,31 +124,23 @@ let
> [...]
> -          ++ lib.optionals finalAttrs.withRuby [
> -            "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
> -          ] ++ lib.optionals (binPath != "") [
> -            "--suffix" "PATH" ":" binPath
> -          ]
> -          ;
> +
> +        binPath = lib.makeBinPath finalAttrs.runtimeDeps;

Maybe just inline it now that it's only referenced once and it's short enough?
