From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat{11,12,13}: fix build on x86_64-darwin
Date: Fri, 10 May 2024 00:00:29 +0000
Message-ID: <310450.c2103622184@nixpkgs.nixlore.dev>
In-Reply-To: <310450@nixpkgs.nixlore.dev>
References: <310450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310450#issuecomment-2103622184
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnatcoll-python3 is failing to build because I’m using a case-sensitive store. The correct casing is `Python.h`, which is what the code uses, so I don’t know why it’s failing.

```
"/private/tmp/nix-build-gnatcoll-python3-24.0.0.drv-1/source/python3/python_support.c"
        depends on non-existent "/nix/store/pg0v125vh429hcxiiwjvjwyb30m7wbx6-python3-3.9.19/include/python3.9/python.h"
        noted in the "/private/tmp/nix-build-gnatcoll-python3-24.0.0.drv-1/source/obj/static/python_support.d"

   compilation of python_support.c failed
```
