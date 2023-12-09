From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Sat, 09 Dec 2023 07:20:43 +0000
Message-ID: <273068.c1848282708@nixpkgs.nixlore.dev>
In-Reply-To: <273068@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#issuecomment-1848282708
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only actual errors/warnings that steam throws at me now are:
- `x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.02 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH ...`
  - Which is an nvidia driver packaging issue. It's missing an RPATH entry.
- `pressure-vessel-wrap[1828867]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"`
  - Which seems new, but I'm not sure what it means or what to do about it.
- `pressure-vessel-wrap[1828867]: W: Found more than one possible libdrm data directory from provider`
  - Which has been there forever, and I'm still not sure what it means or what to do about it.
- `ERROR: ld.so: object '/home/tejing/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.` and similar for 64 bit.
  - Not sure this is even a nixos thing, but if it is, it might be because our `ld.so` expands `LD_PRELOAD` differently than others. `$LIB` expands to `lib` for us, rather than `lib64`, for example.
