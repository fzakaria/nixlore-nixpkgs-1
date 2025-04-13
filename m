From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Sun, 13 Apr 2025 13:22:19 +0000
Message-ID: <343254.c2799951958@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2799951958
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The crash happens precisely here:
> https://github.com/coreylowman/cudarc/blob/e12b2d96877d0bae7266c01df14f257e95bb0020/src/driver/safe/core.rs#L54
> This is the line from where the `DriverError(CUDA_ERROR_UNKNOWN, "unknown error")` is propagated.
> It corresponds to the call of [`cuInit`](https://docs.nvidia.com/cuda/cuda-driver-api/group__CUDA__INITIALIZE.html#group__CUDA__INITIALIZE_1g0a2f1517e1bd8502c7194c3a8c134bc3), [here in `cudarc`](https://github.com/coreylowman/cudarc/blob/e12b2d96877d0bae7266c01df14f257e95bb0020/src/driver/result.rs#L88-L94).

This was actually caused by the `nvidia-uvm` module not being loaded because I use the open driver.
Will be fixed by https://github.com/NixOS/nixpkgs/pull/398355.
