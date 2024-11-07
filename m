From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 11:17:34 +0000
Message-ID: <354161.rc1832505261@nixpkgs.nixlore.dev>
In-Reply-To: <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832505261
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  xkeyboard_config,
> +  perl,
> +  libcxx,
> +  autoPatchelfHook,
> +}:
> +
> +let
> +  arch = "amd64";

I don't think this is useful; we parameterise source from it, but there's no other build right now, and there's a handful of other places we reference the arch (e.g. when going into the directory once we've unpacked the installer).
