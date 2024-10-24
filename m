From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 11:49:54 +0000
Message-ID: <350909.c2435060907@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2435060907
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. If I invoke `cc` manually, it works:
```
# cat test.cpp

#include <Foundation/Foundation.h>

int main() {
    return 0;
}

# nix-shell --pure shell-mac.nix --run "cc -Wall -Werror -Wno-tautological-compare -ObjC test.cpp" && echo ok
ok
```
Probably, I need to modify `buildInputs` directly in graalvm derivation?
