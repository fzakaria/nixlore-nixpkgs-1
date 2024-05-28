From: "EricWF" <EricWF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 28 May 2024 05:26:01 +0000
Message-ID: <304141.c2134369147@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2134369147
X-GitHub-Login: EricWF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stddef.h` header that's missing should be found in the `<clang-install-prefix>/lib/clang/<version>/include/stddef.h`.
On my debian system, the actual path is `/usr/local/lib/clang/19/include/stddef.h`.

In the first case you're building C++, in the second you're building C. In both cases, Clang should be providing the header.

You can add `-v` to the command invocation and Clang should dump the include paths its using, along with diagnostics about any include paths that were added, but don't exist. For example:

`clang -v -xc /dev/null -fsyntax-only`
```c++
ignoring nonexistent directory "/usr/lib/gcc/x86_64-linux-gnu/13/../../../../x86_64-linux-gnu/include"
ignoring nonexistent directory "/include"
#include "..." search starts here:
#include <...> search starts here:
 /usr/local/lib/clang/19/include
 /usr/local/include
 /usr/include/x86_64-linux-gnu
 /usr/include
End of search list.
```
Could you verify that the `lib/clang/<version>/include` is present and contains the `stddef.h` header?
