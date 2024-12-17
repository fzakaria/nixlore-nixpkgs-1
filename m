From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle fetchDeps is platform-dependent
Date: Tue, 17 Dec 2024 17:46:42 +0000
Message-ID: <365375.c2549165388@nixpkgs.nixlore.dev>
In-Reply-To: <365375@nixpkgs.nixlore.dev>
References: <365375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365375#issuecomment-2549165388
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking an example from [jabref](https://github.com/NixOS/nixpkgs/blob/a33ea1ad5c6cb97a3208be54ab68599c4f36e79d/pkgs/applications/office/jabref/default.nix#L122-L127), this should work as for keyboard-layout-editor to resolve dependencies for all architectures:

```nix
  gradleUpdateScript = ''
    runHook preBuild

    gradle nixDownloadDeps -Dos.family=linux -Dos.arch=amd64
    gradle nixDownloadDeps -Dos.family=linux -Dos.arch=aarch64
    gradle nixDownloadDeps -Dos.name='mac os x' -Dos.arch=amd64
    gradle nixDownloadDeps -Dos.name='mac os x' -Dos.arch=aarch64
  '';
```
