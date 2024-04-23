From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Tue, 23 Apr 2024 15:10:07 +0000
Message-ID: <277549.rc1576433526@nixpkgs.nixlore.dev>
In-Reply-To: <277549.rc1569228300@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev> <277549.rc1569228300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#discussion_r1576433526
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-QOkztErJLFXPxCb8MvaXi7jGXeI5A0q8LwZtYddzUZE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ cairo gdk-pixbuf glib libinput libxml2 pango udev ];
> +
> +  postConfigure = ''

Why? I think this makes more semantic sense in configurePhase, since that's where build systems (when they actually support it like autoconf, cmake or meson, and unlike cargo) will do this sort of substitution based on configuration.
