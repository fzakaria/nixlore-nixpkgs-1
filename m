From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 17:52:23 +0000
Message-ID: <307880.rc1667399789@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667399789
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/gen_compile_stubs.py b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env python

not sure it matters due to other dependencies requiring python -- but can make this a bash script.
```bash
 #!/usr/bin/env bash

bytes=($(od -v -A n -t u1 "$1"))
IFS=, cat <<EOF
#pragma once
static const char compile_stubs[] = { ${bytes[*]} };
EOF
```
it seems like this is just used to embed the `compile_stubs` script. that is a csh script. does csh need to be added the closure and the shebang patched?
