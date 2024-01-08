From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Mon, 08 Jan 2024 21:51:32 +0000
Message-ID: <278498.c1881878449@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1881878449
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 I made the following changes for the patch:
- Added `maven-enforcer-plugin` to enforce versioning (as said before)
- Made sure every dep/plugin is versioned (as said before)
- Pinned versioning for `maven-jar-plugin`, `maven-deploy-plugin`,  `maven-resources-plugin`, `maven-site-plugin`, `maven-install-plugin`. `maven-clean-plugin` and `maven-surefire-plugin` since most of the other patches that concern this issue also pinned/added those sections.
- Applied the `mvnParameters` with the modified timestamp as discussed before.

The package builds fine and works using `nix-build -E 'with import <nixpkgs> {}; callPackage ./bytecode-viewer.nix {}' --check`, but when using the command  `nix-build -A bytecode-viewer --check`, being in the root folder of my fork from the `nixpkgs` repo, I get:
```
these 3 derivations will be built:
  /nix/store/9pl1s0i4gj0accyjw57f4dhznh1a11f8-bytecode-viewer.desktop.drv
  /nix/store/zamsxq92njfzwxbkk73h3289s4r28y7i-bytecode-viewer-2.12-maven-deps.drv
  /nix/store/wdycylz9k1p80h76k8d9dw6396dg05b5-bytecode-viewer-2.12.drv
these 5 paths will be fetched (8.73 MiB download, 10.60 MiB unpacked):
  /nix/store/w2m363m6lwk1mrsy6y9m5nj2zv10j06k-apache-maven-3.9.5
  /nix/store/8vd3al9pjbv11q6jd22ivvpn29s3kbkg-copy-desktop-items-hook
  /nix/store/8swlmn8q515qr1qclvgamzm1mxcylwpd-die-hook
  /nix/store/zwgg3kws0jgihzzv1g2m5bkclhbhyscc-icoutils-0.32.3
  /nix/store/78x39jfp604x12lprnjl5mrwd9q183p1-make-shell-wrapper-hook
error: some outputs of '/nix/store/wdycylz9k1p80h76k8d9dw6396dg05b5-bytecode-viewer-2.12.drv' are not valid, so checking is not possible
```
What could be gone wrong here? Since I applied the maven parameter in in the derivation to fix this issue, the origin of this error is yet unknown to me. I am still trying to debug, but if you have any ideas, I would highly appreciate it.
