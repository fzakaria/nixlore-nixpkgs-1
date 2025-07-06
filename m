From: "0-wiz-0" <0-wiz-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libzip: dependency cleanup
Date: Sun, 06 Jul 2025 09:54:51 +0000
Message-ID: <422899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422899
X-GitHub-Login: 0-wiz-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! libzip upstream here.

I browsed

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libzip/package.nix

and noticed it lists perl and groff as dependencies.
perl is not a dependency any longer, the tests are now run with nihtest, a Python program.
I don't know nixpkgs well, so I can't say if groff should be listed - the package does install man pages, but doesn't need groff at build time.

Also, the complete  `preCheck`
https://github.com/NixOS/nixpkgs/blob/6a7f422b1fd34f9a7204572fe8cfc2ab500af48e/pkgs/by-name/li/libzip/package.nix#L51
section can be removed, the `runtest` script doesn't exist any longer since the switch to nihtest (in 1.10, June 2023).

Thanks for packaging libzip!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422899
