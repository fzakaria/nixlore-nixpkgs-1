From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 17:07:38 +0000
Message-ID: <365218.rc1901990094@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1901459704@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1901459704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901990094
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,309 @@
> [...]
> +        # IPv4 local connections:
> +        host    all    all    127.0.0.1/32    trust
> +        # IPv6 local connections:
> +        host    all    all    ::1/128         trust
> +        # Local socket connections:
> +        local   all    all                    trust
> +      '';
> +      extraPlugins = [ pkgs.postgresql16Packages.pgjwt ];

I have now changed it to match the recently renamed option (https://github.com/NixOS/nixpkgs/commit/223a6c6ed0726be1fcc56bb3ecf25c1ae6e99813).
