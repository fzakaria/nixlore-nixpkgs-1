From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.27.2 -> 0.28.2
Date: Wed, 06 Aug 2025 19:55:47 +0000
Message-ID: <423375.r3094031807@nixpkgs.nixlore.dev>
In-Reply-To: <423375@nixpkgs.nixlore.dev>
References: <423375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423375#pullrequestreview-3094031807
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Updating to 0.25.8](https://github.com/NixOS/nixpkgs/pull/423375#issuecomment-3117613454) added new broken packages `plausible` and `firezone-server`.

I tested to build them on GHA.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423375 --package firezone-server --package plausible --package esbuild`
Commit: `6c93acb29b4fa10d6e2acd259baec3e352aa2493`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- esbuild
- firezone-server
- plausible

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- esbuild
- firezone-server
- plausible

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- plausible

  :white_check_mark: 1 package built:

- esbuild

---

Error logs: `x86_64-darwin`

plausible
<pre>configurePhase completed in 11 minutes 57 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Compiling 397 files (.ex)
Generating Plausible.Cldr for 2 locales named [:en, :und] with a default locale named :en
Compiling lib/plausible/cldr.ex (it's taking more than 10s)
Generated plausible app
⠙
> deploy
> node compile.js

⠙⠙OpenSSL configuration error:
140704310442496:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen('/System/Library/OpenSSL//openssl.cnf','rb')
140704310442496:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
140704310442496:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
OpenSSL configuration error:
140704310442496:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen('/System/Library/OpenSSL//openssl.cnf','rb')
140704310442496:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
140704310442496:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
** (Mix) `mix tailwind default --minify` exited with 1</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- plausible

  :white_check_mark: 1 package built:

- esbuild

---

Error logs: `aarch64-darwin`

plausible
<pre>Generated phoenix_ecto app
configurePhase completed in 3 minutes 1 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Compiling 397 files (.ex)
Generating Plausible.Cldr for 2 locales named [:en, :und] with a default locale named :en
Generated plausible app
⠙
> deploy
> node compile.js

⠙⠙OpenSSL configuration error:
8349392640:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen('/System/Library/OpenSSL//openssl.cnf','rb')
8349392640:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8349392640:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
OpenSSL configuration error:
8349392640:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen('/System/Library/OpenSSL//openssl.cnf','rb')
8349392640:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8349392640:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
** (Mix) `mix tailwind default --minify` exited with 1</pre>
