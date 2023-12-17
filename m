From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Sun, 17 Dec 2023 20:45:49 +0000
Message-ID: <273453.rc1429269504@nixpkgs.nixlore.dev>
In-Reply-To: <273453.patch.15a643171de0@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev> <273453.patch.15a643171de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#discussion_r1429269504
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/wlheadless-run \
> +      --prefix PATH : ${lib.makeBinPath [ weston cage gnome.mutter ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath compositors}
```
