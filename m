From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Feb 2025 17:39:35 +0000
Message-ID: <367695.c2661540518@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661540518
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is that `device_mha_operations` are not built in composable_kernel if the requested GPU targets is not one of `gfx90a`, `gfx94*`, or `gfx95*` according to [this line](https://github.com/ROCm/composable_kernel/blob/6b6fcd370bb2e5572422a1ca71d261df02b6263e/library/src/tensor_operation_instance/gpu/CMakeLists.txt#L371), but MIOpen always wants `device_mha_operations`.

I've updated my branch https://github.com/GZGavinZhao/nixpkgs/commit/9c88845504df2f40f91e50f9a091ee99c1e1cbdc. I'm also building it locally right now.
