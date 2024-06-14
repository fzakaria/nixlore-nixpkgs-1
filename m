From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Fri, 14 Jun 2024 10:16:55 +0000
Message-ID: <319053.c2167713362@nixpkgs.nixlore.dev>
In-Reply-To: <319053@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167713362
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With further digging I realized what's going wrong here — on aarch64, ONNX Runtime uses pytorch's cpuinfo to look for CPU core configuration, by looking at info provided by `/sys/devices/system/cpu/{present,possible}`. However, that information is not exposed in the Nix builder, possibly to disallow builders from relying on the build machine's specific hardware configuration that may result in software that doesn't work for other systems. See pytorch/cpuinfo#143, microsoft/onnxruntime#10038.

In my mind, there are two ways going forward — either mark aarch64 builds as broken, or patch ONNX Runtime to build without using cpuinfo by disabling the CMake flag [`onnxruntime_ENABLE_CPUINFO`](https://github.com/microsoft/onnxruntime/blob/983fd8393aa30b0c788275ea6e513a614274e1ba/cmake/CMakeLists.txt#L229). The latter would make ONNX Runtime run much slower since it can't detect advanced CPU features to make it run faster, but I think that's still a better tradeoff than not having it at all.
