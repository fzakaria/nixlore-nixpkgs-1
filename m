From: "N-Parsons" <N-Parsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 17 Mar 2025 11:39:42 +0000
Message-ID: <374771.c2729169842@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2729169842
X-GitHub-Login: N-Parsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got version 0.7.2 running on my system - it needs a couple of updates to this PR, and `hwdata` 0.393, which is not currently in `nixpkgs`.

**For `hwdata`:**
- `version = "0.393";`
- `hash = "sha256-RDp5NY9VYD0gylvzYpg9BytfRdQ6dim1jJtv32yeF3k=";`

**For `lact`:**
- `version = "0.7.2";`
- `hash = "sha256-6nNt/EnJKHdldjpCW2pLPBkU5TLGEaqtnUUBraeRa3I=";`
- `cargoHash = "sha256-NoWngD0LJ+cteoQIJ0iye0MZgmLuuxN2YHHyMqeEABc=";`
- `buildInputs`: `fuse`
- `nativeBuildInputs`: `hwdata` (in order to be able to run the tests)
- `postPatch`: `substituteInPlace lact-daemon/src/tests/mod.rs \
      --replace-fail 'Database::read()' 'Database::read_from_file("${hwdata}/share/hwdata/pci.ids")'`

Is `hwdata` still needed in `buildInputs` if it's in `nativeBuildInputs`?
