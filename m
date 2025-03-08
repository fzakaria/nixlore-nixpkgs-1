From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvino: CPU plugin missing on ARM
Date: Sat, 08 Mar 2025 22:16:21 +0000
Message-ID: <388048.c2708507925@nixpkgs.nixlore.dev>
In-Reply-To: <388048@nixpkgs.nixlore.dev>
References: <388048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388048#issuecomment-2708507925
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried enabling the intel_cpu plugin, and there's a build failure relating to LTO. GCC fails to find symbols from `.../build/source/src/plugins/intel_cpu/thirdparty/ComputeLibrary/build/libarm_compute-static.a` because that library was created without the binutils LTO plugin (`ar` instead of `gcc-ar`), so it is missing its symbol index. The ARM Compute Library is built by calling out to scons:

https://github.com/openvinotoolkit/openvino/blob/master/src/plugins/intel_cpu/thirdparty/ACLConfig.cmake

So it's not sufficient to set `CMAKE_AR` and `CMAKE_RANLIB`. These need to be set for overridden for scons as well.
