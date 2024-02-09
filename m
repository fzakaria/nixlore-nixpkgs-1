From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Fri, 09 Feb 2024 15:11:00 +0000
Message-ID: <287764.c1937002662@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002662
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ashvith10 you'll need then to scan `LD_DEBUG=libs setzer |& less` (I guess) and find out where `/gnu/store/6ncav55lbk5kqvwwflrzcr41hp5jbq0c-gcc-11.3.0-lib/lib/libstdc++.so.6` came from.

For future posters: please do go through these steps (adjusted to your environment) in advance and attach information on what configuration exactly leads to the failure:

- Which libc/libstdc++ versions your nixpkgs is using.
- Which libc/libstdc++ versions your host distribution uses.
- The path of the libc actually loaded, the path to the libstdc+++ actually loaded.
- Why did the linker choose to load one (e.g. nixpkgs)  over the other (e.g. host distribution): which `ld.so` (`ld-linux.so`) was used, was it ask to `LD_PRELOAD` something, did one of the parties override the normal behaviour of the linker using `LD_LIBRARY_PATH`, was the path picked up from `DT_RUNPATH` or Guix-style per-dso `ld.so.cache`, or from the host's global `/etc/ld.so.conf`

Again, if you need help inferring those, please do reach out e.g. in the Nix/NixOS Support room on Matrix
