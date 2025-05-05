From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2: add zstd
Date: Mon, 05 May 2025 00:59:38 +0000
Message-ID: <403646.c2849671236@nixpkgs.nixlore.dev>
In-Reply-To: <403646@nixpkgs.nixlore.dev>
References: <403646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403646#issuecomment-2849671236
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that work as well? The compilation fails at `get_c_extension_status` and [I understood this line](https://github.com/rpy2/rpy2/blob/2125df47486b32981690a3d6a0aae79be3ed7e5c/rpy2-rinterface/setup.py#L125) to imply that R needs to be patched not rpy2. IIUC it's looking for libraries based on what's passed to R's `LDFLAGS` which is why you can't just add zstd to any of the inputs and get it to compile. LMK if I missed something here!
