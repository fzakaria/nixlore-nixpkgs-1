From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xoscope
Date: Tue, 31 Dec 2024 17:47:59 +0000
Message-ID: <369624.c2566623303@nixpkgs.nixlore.dev>
In-Reply-To: <369624@nixpkgs.nixlore.dev>
References: <369624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369624#issuecomment-2566623303
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

figuring out the errors was a matter of taking the [GCC 14 porting guide](https://gcc.gnu.org/gcc-14/porting_to.html#c) and just throwing them all into `NIX_CFLAGS_COMPILE`, then narrowing down which were the issue:
```nix
env = {
    NIX_CFLAGS_COMPILE = toString [
      "-Wno-error=implicit-int"
      "-Wno-error=int-conversion"
    ];
  };
```
...and then fixing those errors in the `./configure`:
```sh
#include <stddef.h> // add this for NULL
#include <comedilib.h>
int main() { // add int
       comedi_get_cmd_generic_timed(NULL, 0, NULL, 0, 0); // switch arg 2 to an int
}
```
