From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspector: init at 0.2.0
Date: Mon, 21 Oct 2024 09:22:04 +0000
Message-ID: <349656.rc1808407426@nixpkgs.nixlore.dev>
In-Reply-To: <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
References: <349656@nixpkgs.nixlore.dev> <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349656#discussion_r1808407426
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/Nokse22/inspector";
> +    description = "A Gtk4 Libadwaita wrapper for various system info cli commands";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    mainProgram = "inspector";
> +    maintainers = with maintainers; [ mksafavi ];
> +  };

`with lib` in meta is highly discouraged nowadays
See: #208242
```suggestion
  meta = {
    homepage = "https://github.com/Nokse22/inspector";
    description = "A Gtk4 Libadwaita wrapper for various system info cli commands";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    mainProgram = "inspector";
    maintainers = with lib.maintainers; [ mksafavi ];
  };
```
