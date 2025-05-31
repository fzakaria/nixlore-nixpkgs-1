From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amf-headers: fix hash
Date: Sat, 31 May 2025 00:51:26 +0000
Message-ID: <412440.c2923844375@nixpkgs.nixlore.dev>
In-Reply-To: <412440@nixpkgs.nixlore.dev>
References: <412440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412440#issuecomment-2923844375
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got the same locally
```
❯ nix-build -A amf-headers      
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
these 2 derivations will be built:
  /nix/store/xmyr09r08c2p3x74f64vz5x56dqnyhk2-source.drv
  /nix/store/krgdacb18pj94zni2drcl2n1hhx6cvkd-amf-headers-1.4.36.drv
building '/nix/store/xmyr09r08c2p3x74f64vz5x56dqnyhk2-source.drv'...

trying https://github.com/GPUOpen-LibrariesAndSDKs/AMF/archive/v1.4.36.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  170M    0  170M    0     0  7393k      0 --:--:--  0:00:23 --:--:-- 6904k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/xmyr09r08c2p3x74f64vz5x56dqnyhk2-source.drv':
        likely URL: https://github.com/GPUOpen-LibrariesAndSDKs/AMF/archive/v1.4.36.tar.gz
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-0PgWEq+329/EhI0/CgPsCkJ4CiTsFe56w2O+AcjVUdc=
error: 1 dependencies of derivation '/nix/store/krgdacb18pj94zni2drcl2n1hhx6cvkd-amf-headers-1.4.36.drv' failed to build
```
looks like maybe upstream re-tagged or something? release was [April](https://github.com/GPUOpen-LibrariesAndSDKs/AMF/releases/tag/v1.4.36) but this package was bumped in February.
