From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Mon, 22 Apr 2024 20:28:13 +0000
Message-ID: <283405.c2070895653@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#issuecomment-2070895653
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @pbsds 
>
> LGTM, but there seems to some missing dynamic linking.
> 
> ...
> 
> I assume this is fine?

Right, the `aesm_service` binary wrapper sets the `LD_LIBRARY_PATH` to include these libs.

```bash
makeWrapper $out/aesm/aesm_service $out/bin/aesm_service \
  --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ protobuf ]}:$out/aesm \
  --chdir "$out/aesm"
```
