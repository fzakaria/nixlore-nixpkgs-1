From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Mon, 29 Apr 2024 17:43:03 +0000
Message-ID: <277549.rc1583475088@nixpkgs.nixlore.dev>
In-Reply-To: <277549.patch.6fbb21cef49d@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev> <277549.patch.6fbb21cef49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#discussion_r1583475088
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cargoHash = "sha256-QOkztErJLFXPxCb8MvaXi7jGXeI5A0q8LwZtYddzUZE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ cairo gdk-pixbuf glib libinput libxml2 pango udev ];
> +
> +  postConfigure = ''
> +    substituteInPlace src/*.rs --replace /usr/share $out/share

```suggestion
    substituteInPlace src/*.rs --replace /usr/share $out/share
    substituteInPlace etc/systemd/system/tiny-dfr.service --replace /usr/bin $out/bin
```
It would be cool to also patch the service file, so that later one can use it like
```
systemd.packages = [ pkgs.tiny-dfr ];
```
