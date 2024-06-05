From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce.xfmpc: init at 0.3.1-2024-05-29
Date: Wed, 05 Jun 2024 10:19:29 +0000
Message-ID: <316510.rc1627443249@nixpkgs.nixlore.dev>
In-Reply-To: <316510.patch.616827fd9a24@nixpkgs.nixlore.dev>
References: <316510@nixpkgs.nixlore.dev> <316510.patch.616827fd9a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316510#discussion_r1627443249
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    xfce4-dev-tools
> +    pkg-config
> +    vala
> +    # Needed both here and in buildInputs for cross compilation to work
> +    libxfce4ui
> +    libxfce4util

Ugh, it looks like the cross `libxfce4{ui,util}` build failed to find native `vapigen` and thus not building the `*.vapi` files.
