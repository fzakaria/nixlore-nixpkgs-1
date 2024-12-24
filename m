From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reminders: init at 4.0-unstable-2023-05-03
Date: Tue, 24 Dec 2024 10:45:59 +0000
Message-ID: <363748.rc1896645071@nixpkgs.nixlore.dev>
In-Reply-To: <363748.patch.b1b419caf8ab@nixpkgs.nixlore.dev>
References: <363748@nixpkgs.nixlore.dev> <363748.patch.b1b419caf8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363748#discussion_r1896645071
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reminders/package.nix b/pkgs/by-name/re/reminders/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    appstream # `appstreamcli`
> +    glib # `glib-compile-schemas`
> +    gtk4 # `gtk-update-icon-cache`

Could you set strictDeps = true to ensure these are really only used during the build, not linked into the result?
