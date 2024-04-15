From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpdevil 1.11.1 -> plattenalbum 2.0.1
Date: Mon, 15 Apr 2024 12:10:21 +0000
Message-ID: <298658.rc1565676582@nixpkgs.nixlore.dev>
In-Reply-To: <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
References: <298658@nixpkgs.nixlore.dev> <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298658#discussion_r1565676582
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plattenalbum/package.nix b/pkgs/by-name/pl/plattenalbum/package.nix
> @@ -1,33 +1,57 @@
> [...]
> +    libadwaita
>    ];
>  
>    buildInputs = [
> -    gdk-pixbuf glib libnotify
> +    gdk-pixbuf
> +    glib
> +    libnotify

As far as I can see plattenalbum does not use libnotify or notify-py, but uses gnomes GNotification directly.

Please remove the dependencies on `notify-py` and `libnotify`
