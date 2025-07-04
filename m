From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chibi: pass out dir when calling make
Date: Fri, 04 Jul 2025 07:28:41 +0000
Message-ID: <422313.c3034818130@nixpkgs.nixlore.dev>
In-Reply-To: <422313@nixpkgs.nixlore.dev>
References: <422313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422313#issuecomment-3034818130
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From this PR:

```console
[nix-shell:~/.cache/nixpkgs-review/pr-422313-1]$ cat ./results/chibi-x86_64-linux/lib/pkgconfig/chibi-scheme.pc
# pkg-config
prefix=/nix/store/ipc58z3xadajvd39xzjnc9qpgn0rjyr3-chibi-scheme-0.11
exec_prefix=${prefix}
libdir=/nix/store/ipc58z3xadajvd39xzjnc9qpgn0rjyr3-chibi-scheme-0.11/lib
includedir=${prefix}/include
version=0.11.0

Name: chibi-scheme
URL: http://synthcode.com/scheme/chibi/
Description: Minimal Scheme Implementation for use as an Extension Language
Version: ${version}
Libs: -L${libdir} -lchibi-scheme
Libs.private: -dl -lm
Cflags: -I${includedir}
```

compared to master

```console
[alice@applePrincess:~/work/nixpkgs]$ git rev-parse HEAD
3288b53ab1198f65f7174d72246864fbeac7a94a

[alice@applePrincess:~/work/nixpkgs]$ nix build .#chibi

[alice@applePrincess:~/work/nixpkgs]$ cat ./result/lib/pkgconfig/chibi-scheme.pc
# pkg-config
prefix=/usr/local
exec_prefix=${prefix}
libdir=/usr/local/lib
includedir=${prefix}/include
version=0.11.0

Name: chibi-scheme
URL: http://synthcode.com/scheme/chibi/
Description: Minimal Scheme Implementation for use as an Extension Language
Version: ${version}
Libs: -L${libdir} -lchibi-scheme
Libs.private: -dl -lm
Cflags: -I${includedir}
```
