From: "tfkhdyt" <tfkhdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Mon, 02 Dec 2024 23:42:53 +0000
Message-ID: <331478.rc1866772459@nixpkgs.nixlore.dev>
In-Reply-To: <331478.rc1865636682@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.rc1865636682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r1866772459
X-GitHub-Login: tfkhdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minipom/package.nix b/pkgs/by-name/mi/minipom/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-hUhGU2w4ndmU7KpFr+E4tTWkvpI8PuglPXRkyf1Q2Ys=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

Seems like imported cargoLock is required by `cargo-tauri.hook`, I get this error after replacing cargoLock.lockFile to cargoHash:

```
Running phase: unpackPhase
unpacking source archive /nix/store/q4q0yid5kwz64lvfl80ixgbdhymmq43c-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase

ERROR: The Cargo.lock file doesn't exist

Cargo.lock is needed to make sure that cargoHash/cargoSha256 doesn't change
when the registry is updated.
```

This is another Tauri app in nixpkgs that does the same thing regarding importing Cargo.lock:

https://github.com/NixOS/nixpkgs/tree/6af89f26532b8255bd5cecba35a1ebf72da3892b/pkgs/by-name/po/pot
