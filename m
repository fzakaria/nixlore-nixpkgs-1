From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/python3Packages: pytest segfaults across multiple packages on Apple silicon
Date: Sat, 12 Jul 2025 19:16:57 +0000
Message-ID: <423831.c3065985369@nixpkgs.nixlore.dev>
In-Reply-To: <423831@nixpkgs.nixlore.dev>
References: <423831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423831#issuecomment-3065985369
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's another error, this time when building `python3Packages.optuna-dashboard`:
```sh
       > python_tests/preferential/test_samplers.py .Fatal Python error: Segmentation fault
       >
       > Thread 0x00000003502d3000 (most recent call first):
       >   <no Python frame>
       >
       > Thread 0x00000001fc105f00 (most recent call first):
       >   File "/nix/store/brw0knlmj41cxn822agj7mvlsl1m4va7-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/distributions/multivariate_normal.py", line 187 in __init__
       >   File "/nix/store/qbkvqqdycq76nwx17zjrk7ly3142aai0-python3.12-gpytorch-1.14/lib/python3.12/site-packages/gpytorch/distributions/multivariate_normal.py", line 65/nix/store/0znljckc2qhpsjs033wjc07xzqiysp3g-pytest-check-hook/nix-support/setup-hook: line 23:  2685 Segmentation fault: 11  /nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"
```
@GaetanLepage Sorry, I need your eyes on this one.
