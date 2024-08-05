From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 05 Aug 2024 14:11:45 +0000
Message-ID: <310474.rc1704186011@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1704186011
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    gdk-pixbuf
> +    pango
> +
> +  ];
> +  extraBwrapArgs = [
> +    "--bind /var/lib/todesk /opt/todesk/config" # create the folder before bind to avoid permission denided.
> +    "--bind ${todesk-unwrapped}/bin /opt/todesk/bin"
> +    "--bind /home /home"

```suggestion
    "--bind /home /home"
```
why do we need to `bind` the home folder of all users?
