From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Tue, 05 Dec 2023 18:29:49 +0000
Message-ID: <272063.c1841375791@nixpkgs.nixlore.dev>
In-Reply-To: <272063@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#issuecomment-1841375791
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Colmap broken because we didn't handle the `cudaCapabilities` and the upstream hard-codes old architectures unsupported by our cuda release. Also upstream uses the legacy `FindCUDA.cmake` by default and `FindCUDAToolkit.cmake` only as a fallback: https://github.com/colmap/colmap/blob/c0355417328f3706a30a9265fd52bc7a5aa4cb8c/cmake/FindDependencies.cmake#L88-L119. Since we set flags for both unconditionally, they end up using FindCUDA...
- Gromacs seems to succeed locally
- `gromacsDouble` + cuda unsupported upstream; we should add broken = true, but this is out of scope now
- tiny-cuda-nn broken on master presumably after a cuda bump; adding a fix
