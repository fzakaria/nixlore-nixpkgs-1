From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appmenu-glib-translator: init at 25.04
Date: Sat, 21 Jun 2025 08:36:24 +0000
Message-ID: <418435.rc2159978855@nixpkgs.nixlore.dev>
In-Reply-To: <418435.patch.933ee4c35bb4@nixpkgs.nixlore.dev>
References: <418435@nixpkgs.nixlore.dev> <418435.patch.933ee4c35bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418435#discussion_r2159978855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ninja
> +
> +    pkg-config
> +    wrapGAppsHook3
> +    vala
> +  ];
> +
> +  buildInputs = [

Both GLib and gdk-pixbuf are in Requires field of the pkg-config file so they should go to `propagatedBuildInputs`.

Though gdk-pixbuf is only a private dependency so the pkg-config file should be fixed upstream, and then it can go back to `buildInputs`.

**Edit:** Actually, the code depending on gdk-pixbuf is [commented](https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/commit/919686a7d75c26629db6aa75b0f305b7c5e4556a)/[preprocessed](https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/commit/8c0880e7b2ad9eba3681005824a9713f5833f192) out so the `gdk-pixbuf` dependency can be removed to no ill effect.

**Edit 2**: Implemented the former in https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/merge_requests/272
