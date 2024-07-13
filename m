From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sat, 13 Jul 2024 16:04:52 +0000
Message-ID: <326677.c2226974692@nixpkgs.nixlore.dev>
In-Reply-To: <326677@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#issuecomment-2226974692
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> # https://phoneky.com/games/?id=j3j89646
> $ sha256sum ~/Downloads/splinter_cell_double_240x320_147976.jar
> 7454b5481f01ea470835e686df78ea142853ddf963d9444822cfac93c31cdfbf  /home/kreyren/Downloads/splinter_cell_double_240x320_147976.jar
> $ export file="~/Download/splinter_cell_double_240x320_147976.jar"
> $ NIXPKGS_ALLOW_INSECURE=1 nix shell 'github:Sigmanificient/nixpkgs/J2ME#j2me' 'github:nixos/nixpkgs#pkgs.jdk' --impure --command java $(NIXPKGS_ALLOW_INSECURE=1 nix eval 'github:Sigmanificient/nixpkgs/J2ME#j2me.outPath' --impure --raw)/share/java/freej2me-sdl.jar "file://$file" 240 320
> Error: Could not find or load main class .nix.store.65zhxs2zaix6jrcjm8x0dpv5wgs645sm-j2me-0-unstable-2024-02-16.share.java.freej2me-sdl.jar
> Caused by: java.lang.ClassNotFoundException: /nix/store/65zhxs2zaix6jrcjm8x0dpv5wgs645sm-j2me-0-unstable-2024-02-16/share/java/freej2me-sdl/jar
> $ ls /nix/store/65zhxs2zaix6jrcjm8x0dpv5wgs645sm-j2me-0-unstable-2024-02-16/share/java/
> freej2me.jar  freej2me-lr.jar  freej2me-sdl.jar
> ```
> 
> Doesn't seem to work on my end :(
> 
> NixOS Config Reference: [NiXium-org/NiXium@`db7f7af`/src/nixos/machines/sinnenfreude](https://github.com/NiXium-org/NiXium/tree/db7f7af8a4c278f1e9f7d77c56c66e6b18419e6e/src/nixos/machines/sinnenfreude)

Try using 
```bash
file=$(realpath ~/Downloads/splinter_cell_double_240x320_147976.jar)
java -jar result/share/java/freej2me-sdl.jar "file://$file" 240 320
```
(added `realpath` because it requires an absolute path)
Maybe i should add this script in bin?
