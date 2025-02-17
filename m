From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Mon, 17 Feb 2025 14:48:04 +0000
Message-ID: <352330.rc1958360617@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1957887681@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1957887681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1958360617
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    pam
> +    systemd
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/swaylock-plugin --suffix PATH : ${lib.getBin swaybg}

Ah yeah, good point, I should have used makeBinPath here!
