From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanshi: 1.5.1 -> 1.6.0
Date: Tue, 30 Apr 2024 14:15:36 +0000
Message-ID: <307991.rc1584908375@nixpkgs.nixlore.dev>
In-Reply-To: <307991.rc1584874256@nixpkgs.nixlore.dev>
References: <307991@nixpkgs.nixlore.dev> <307991.rc1584874256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307991#discussion_r1584908375
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/kanshi/default.nix b/pkgs/tools/wayland/kanshi/default.nix
> @@ -8,25 +8,30 @@
> [...]
>    depsBuildBuild = [
>      pkg-config
>    ];
>    nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
> -  buildInputs = [ wayland libvarlink ];
> +  buildInputs = [ wayland libvarlink libscfg ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [

You are fine. I think this is a good way of doing it, but generally people don't like directly setting environment variables in cases like this 🤷
