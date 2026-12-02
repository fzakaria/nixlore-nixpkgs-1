From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: migrate to by-name, use finalAttrs, inline let bindings
Date: Wed, 02 Dec 2026 14:54:59 +0000
Message-ID: <591381.rc4771472931@nixpkgs.nixlore.dev>
In-Reply-To: <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev> <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381#discussion_r4771472931
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202145459.5ojRqaf3F6bWvddyko6N7kCdqnug0joYmsMqRbGgrXE@z>

> diff --git a/pkgs/by-name/sq/squeak/package.nix b/pkgs/by-name/sq/squeak/package.nix

```suggestion
     --replace-fail 'read a' 'a=y' \
     --replace-fail $'if [ $# -ge 1 ]; then\n\tINSTALLDIR="$1"; shift\nfi\n' "" \
     --replace-fail 'config/configure' 'config/configure "$@"' \
     --replace-fail 'make install' '# make install'
```
