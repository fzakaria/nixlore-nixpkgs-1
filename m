From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sun, 23 Nov 2025 03:38:19 +0000
Message-ID: <307132.c3567442071@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#issuecomment-3567442071
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things I discovered while using this:

The VTune version likely needs to get updated because nixpkgs has moved onto clang-opencl 15. I temporarily added it (`"libopencl-clang.so.14"`) to `autoPatchelfIgnoreMissingDeps` to get things working. I couldn't figure out how to work the update script.

For some of the GPU profiling functionality, I found that it needed the Intel Metrics Discovery library as a runtime dependency:
```
{ stdenv, fetchFromGitHub, cmake, libdrm }:

stdenv.mkDerivation {
  pname = "intel-metrics-discovery";
  version = "2025-09-09";

  src = fetchFromGitHub {
    owner = "intel";
    repo = "metrics-discovery";
    rev = "1524a7a75f5847c23ea69e1974ec6c4245f53452";
    sha256 = "sha256-AgrCJR10B1rtk/VLx7k5I3A4ZVhHoF3p4oxyiY4yAnI=";
  };

  nativeBuildInputs = [cmake];
  buildInputs = [libdrm];
}
```

Adding it to `runtimeDependencies` / `buildInputs` was oddly not enough -- I had to add it to `LD_LIBRARY_PATH`.

It also complains that the Intel Sampling Drivers are not available, even though I've done `sudo modprobe sep5 pax` which are the only modules compiled by the `intel-vtune-sepdk` derivation.
