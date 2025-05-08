From: "Futarimiti" <Futarimiti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.system-fileio
Date: Thu, 08 May 2025 00:38:32 +0000
Message-ID: <404867.c2860947447@nixpkgs.nixlore.dev>
In-Reply-To: <404867@nixpkgs.nixlore.dev>
References: <404867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404867#issuecomment-2860947447
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stack also depends on this.

Temporary workaround - add this to `nixpkgs.overlays`

```
self: super: {
  haskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: {
      system-fileio = hsuper.system-fileio.overrideAttrs (_: {
        doCheck = false;
      });
    };
  };
}
```
