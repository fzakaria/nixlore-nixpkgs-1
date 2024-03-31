From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sst: init at 0.0.246
Date: Sun, 31 Mar 2024 15:29:36 +0000
Message-ID: <300478.c2028798162@nixpkgs.nixlore.dev>
In-Reply-To: <300478@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478#issuecomment-2028798162
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it also fetches Pulumi too, though it might not matter if the Pulumi builds are `CGO_ENABLED=0`.

IMO, the absolute best case would probably be to change the behavior upstream so that it is possible to override which executables are used for Bun and Pulumi. Environment variables would work here, though they're maybe not the prettiest solution.

Getting fetched binaries to work as-is would be ugly though it is possible. The only thing that `bun` binary seems to link to is libc, libm, libpthread, and libdl, so basically, just glibc stuff. This would be easy to solve with `LD_LIBRARY_PATH`, but it won't work: the executable is dynamic and will thus have a `DT_INTERP` pointing at the FHS glibc dynamic linker path `/lib64/ld-linux-x86-64.so.2` (or the equivalent for a different arch.) This won't be present on a stock NixOS setup. So I think it would be necessary to use [buildFHSEnv](https://ryantm.github.io/nixpkgs/builders/special/fhs-environments/#sec-fhs-environments) if you want it to work best. This might be best until there is a release which opens up a better path forward.
