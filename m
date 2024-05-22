From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add CPU model to target platform
Date: Wed, 22 May 2024 01:16:33 +0000
Message-ID: <313530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313530
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Purpose

To specify CPU level optimizations for the package instance.

## Why?

Some users may want to compile packages for their specific CPU model instead of for the generic model on their platform. This could have the added benefit of extra performance by using CPU instructions for their specific CPU instead of generic instructions.

## How?

Inside nixpkgs, we could update `targetPlatform` to include `cpuModel` or add to `parsed.cpu` a `model` attribute which defaults to `"generic"`.  Furthermore, we can change `crossSystem.config` to allow for a CPU model. An example of an acceptable value could be `aarch64-unknown-linux-gnu-apple-m1`. This could be implemented into CC wrapper so we don't have to always specify the CPU model to the compiler. I know clang has this support built in but I am not sure about GCC.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313530
