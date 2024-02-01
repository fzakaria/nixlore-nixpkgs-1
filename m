From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: init at 0.1.6
Date: Thu, 01 Feb 2024 13:16:39 +0000
Message-ID: <280599.rc1474451843@nixpkgs.nixlore.dev>
In-Reply-To: <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
References: <280599@nixpkgs.nixlore.dev> <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280599#discussion_r1474451843
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-hello/package.nix b/pkgs/by-name/nw/nwg-hello/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      --replace "/usr/share/xsessions" "/run/current-system/sw/share/xsessions" \
> +      --replace "/usr/share/wayland-sessions" "/run/current-system/sw/share/wayland-sessions"
> +
> +    substituteInPlace nwg-hello-default.json \
> +      --replace "/usr/share/xsessions" "/run/current-system/sw/share/xsessions" \
> +      --replace "/usr/share/wayland-sessions" "/run/current-system/sw/share/wayland-sessions"
> +
> +    substituteInPlace nwg_hello/ui.py --replace '/usr/share/nwg-hello' $out/share/nwg-hello

```suggestion
    substituteInPlace nwg_hello/ui.py --replace '/usr/share/nwg-hello' "$out/share/nwg-hello"
```
