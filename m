From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 10 Dec 2023 13:37:01 +0000
Message-ID: <273280.c1848967996@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848967996
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to disable locking entirely. Putting this in my nixos config is working for me:

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      # Fixes a problem that attempt to access /nix/store/.../var/lock .
      # Without this, the scanner is not detected.
      sane-backends = prev.sane-backends.overrideAttrs
        ({ configureFlags ? [ ], ... }: {
          configureFlags = configureFlags ++ [ "--disable-locking" ];
        });
    })
  ];
}
```
