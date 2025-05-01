From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignition: init at 1.1.3
Date: Thu, 01 May 2025 15:28:21 +0000
Message-ID: <385228.rc2070409855@nixpkgs.nixlore.dev>
In-Reply-To: <385228.rc2070296134@nixpkgs.nixlore.dev>
References: <385228@nixpkgs.nixlore.dev> <385228.rc2070296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385228#discussion_r2070409855
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ninja
> +    pkg-config
> +
> +    appstream
> +    blueprint-compiler
> +    desktop-file-utils
> +    gettext
> +    gtk4

Using `wrapGAppsHook4` adds `gtk4` to both `buildInputs` and `nativeBuildInputs`.
Meaning we could just as well remove `gtk4` from the `nativeBuildInputs`.

Should I do it?
