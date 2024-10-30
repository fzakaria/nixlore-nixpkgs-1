From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pidgin3: init at 2.92.1
Date: Wed, 30 Oct 2024 13:56:20 +0000
Message-ID: <350411.rc1822696657@nixpkgs.nixlore.dev>
In-Reply-To: <350411.patch.55aeb6ea547b@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev> <350411.patch.55aeb6ea547b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411#discussion_r1822696657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pidgin3/package.nix b/pkgs/by-name/pi/pidgin3/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  mesonFlags = [
> +    # Haven't figured out how to make kwallet discoverable to meson
> +    (lib.mesonEnable "kwallet" false)

maybe it wants kwallet5 or 6 only?
