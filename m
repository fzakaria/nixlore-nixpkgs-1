From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Mon, 27 Nov 2023 18:03:57 +0000
Message-ID: <269639.c1828353911@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1828353911
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python3Packages.pymc` situation is pretty ugly:
- It depends on `numba` which brings in the run-file based `cudatoolkit-12` and the corresponding `cudnn`
- It depends on `jaxlib` and `tensorflow` which depend on the runfile-based `cudatoolkit-11` and the corresponding `cudnn`
- It also implicitly depends on `cupy` and `cutensor`


Somebody's got to untangle this mess, but not in this PR I think
