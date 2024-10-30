From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Wed, 30 Oct 2024 08:42:36 +0000
Message-ID: <343254.c2446199446@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2446199446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails to build with `cudaSupport` enabled:
```
error[E0063]: missing field `seed_value` in initializer of `cuda_backend::device::CudaDevice`
   --> /build/cargo-vendor-dir/candle-core-0.7.2/src/cuda_backend/device.rs:203:12
    |
203 |         Ok(Self {
    |            ^^^^ missing `seed_value`
```
