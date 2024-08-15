From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsCross.avr.stdenv.cc` doesn't work with `-mmcu=attiny2313a`
Date: Thu, 15 Aug 2024 17:12:41 +0000
Message-ID: <334906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334906
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
#include <avr/sleep.h>

int main()
{
    sleep_mode();
}
```
Fails
`nix shell ".#pkgsCross.avr.stdenv.cc" --command avr-gcc -mmcu=attiny2313a main.c`

Doesn't fail
`nix shell ".#pkgsCross.avr.stdenv.cc" --command avr-gcc -mmcu=atmega8 main.c`

https://github.com/NixOS/nixpkgs/pull/220442 fixed this it but was [reverted](https://github.com/NixOS/nixpkgs/pull/295954)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334906
