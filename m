From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libsForQt5:_fix_using_`pkgsCross.aarch64-multip?= =?utf-8?q?latform.pkgsBuildTarge=E2=80=A6?=
Date: Tue, 14 Nov 2023 15:51:36 +0000
Message-ID: <267323.c1810501131@nixpkgs.nixlore.dev>
In-Reply-To: <267323@nixpkgs.nixlore.dev>
References: <267323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267323#issuecomment-1810501131
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. This breaks splicing for me in context of #267311. I get

```
these 12 derivations will be built:
  /nix/store/1h7xrwmani4j6xfl6q2jq3c153105agh-wrap-qt5-apps-hook.drv
  /nix/store/3rl93xqmpkd8ckns32hssh41gp84170k-qtwebchannel-5.15.10.drv
  /nix/store/a9f9sscsf9606l24agzlbrj5qxzcvmy2-qtx11extras-5.15.10.drv
  /nix/store/pa7kmvp0zi2dkzn225z9byq0vasdkj3s-qtmultimedia-5.15.10.drv
  /nix/store/sll8wswvfnc9xv774ayz9iqj9fcxgwyj-qtlocation-5.15.10.drv
  /nix/store/y6wzvabl844pcsnfcw5pwvrzjyhf4r31-qtsensors-5.15.10.drv
  /nix/store/i0vgnq5x7zvr3gc000d1iyrh3wvbwymk-qtwebkit-5.212.0-alpha4.drv
  /nix/store/n44cbggvv24gynpny8wsk9frafncw9yw-qttools-5.15.10.drv
  /nix/store/7kdlzgrgdi3v3hhk26yhmdpvdvq9m06l-goldendict-aarch64-unknown-linux-gnu-1.5.0.drv
```
Instead of
```
these 5 derivations will be built:
  /nix/store/3hmsnj0rvbv9jmh8r9srhzkvw8gimcy1-qttools-aarch64-unknown-linux-gnu-5.15.10.drv
  /nix/store/i9mgvr7ghz0d0g6m94jppwm4rxz2m00f-goldendict-aarch64-unknown-linux-gnu-1.5.0.drv
```
