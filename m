From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whipper execution fails with ImportError
Date: Sun, 26 May 2024 12:35:57 +0000
Message-ID: <312306.c2132205454@nixpkgs.nixlore.dev>
In-Reply-To: <312306@nixpkgs.nixlore.dev>
References: <312306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312306#issuecomment-2132205454
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix repl
nix-repl> :lf nixpkgs
nix-repl> :u legacyPackages.x86_64-linux.whipper.overrideAttrs (old: { nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ legacyPackages.x86_64-linux.wrapGAppsHook ]; dontWrapGApps = true; makeWrapperArgs = old.makeWrapperArgs ++ [ "\${gappsWrapperArgs[@]}" ]; })
[nix-shell:~]$ whipper
usage: whipper [-R] [-v] [-h] [-e {never,failure,success,always}] [-c DRIVE_AUTO_CLOSE]

<rest omitted for brevity>
```
Also no double-wrapping.
