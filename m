From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Mon, 17 Feb 2025 09:25:11 +0000
Message-ID: <352330.rc1957887681@nixpkgs.nixlore.dev>
In-Reply-To: <352330.patch.40386f1a37ac@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.patch.40386f1a37ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1957887681
X-GitHub-Login: katexochen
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

Currently seeing

```
$ ./result/bin/swaylock-plugin 
Forked background plugin (pid = 10994): swaybg -c '#ffffff' -o '*' -i '/nix/store/lknmh8fb86r2if9czmr9k57sd8p77syl-pastel.png' -m fill
sh: line 1: swaybg: command not found
```

```suggestion
    wrapProgram $out/bin/swaylock-plugin --suffix PATH : ${lib.getBin swaybg}/bin
```
