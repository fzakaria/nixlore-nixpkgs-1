From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytrogen: init at 0.5.8
Date: Wed, 22 Jan 2025 17:28:55 +0000
Message-ID: <374883.rc1925706599@nixpkgs.nixlore.dev>
In-Reply-To: <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
References: <374883@nixpkgs.nixlore.dev> <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374883#discussion_r1925706599
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  postBuild = ''
> +    install -Dm644 org.Waytrogen.Waytrogen.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas
> +    glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 waytrogen.desktop $out/share/applications/waytrogen.desktop

Shouldn't this be done only if `stdenv.hostPlatform.isLinux` ?
