From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: use mesonCheckFlags
Date: Tue, 14 May 2024 10:46:13 +0000
Message-ID: <311613.rc1599802011@nixpkgs.nixlore.dev>
In-Reply-To: <311613.patch.da0cb25032c0@nixpkgs.nixlore.dev>
References: <311613@nixpkgs.nixlore.dev> <311613.patch.da0cb25032c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311613#discussion_r1599802011
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -269,13 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  checkPhase = ''
> -    runHook preCheck
> -
> -    meson test --print-errorlogs
> -
> -    runHook postCheck
> -  '';
> +  mesonCheckFlags = [ "--print-errorlogs" ];

Unrelated to this PR, I wonder if we should not have the setup hook do this by default. Unless one is building with `--keep-failed` the logs will be discarded, requiring building one more time when debugging.
