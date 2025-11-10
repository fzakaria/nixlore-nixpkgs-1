From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Mon, 10 Nov 2025 23:38:17 +0000
Message-ID: <320616.c3514359246@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3514359246
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I figured out this is a GCC bug. https://github.com/google/highway/issues/2250

This fixes it for my Ampere desktop:
```
    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.cc.isGNU) [
      # Workaround for a GCC bug https://github.com/google/highway/issues/2250
      (lib.cmakeFeature "CMAKE_CXX_FLAGS_RELEASE" "-O2")
    ]
```
