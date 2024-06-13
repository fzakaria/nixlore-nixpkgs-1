From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obs: add vpl-gpu-rt
Date: Thu, 13 Jun 2024 00:57:16 +0000
Message-ID: <319429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319429
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Needed for [Intel Quick Sync hardware encoding](https://obsproject.com/kb/hardware-encoding#qsv). Without it, trying to stream with the QuickSync Video Encoder, you get an error:

    Starting the output failed. Please check the log for details.

    02:37:16.446: Failed to initialize MFX
    02:37:16.447: [qsv encoder: 'msdk_impl'] Specified object/item/sync point not found. (MFX_ERR_NOT_FOUND)

Ping @evanrichter @PJungkamp 

## Things done

- [x] Built on `x86_64-linux`
  - `vpl-gpu-rt` is [broken on other architectures](https://github.com/intel/vpl-gpu-rt/issues/303). Since obs builds on those, only conditionally adding it
- [x] Checked that the error disappears and that hardware encoding is used (using `intel_gpu_top`)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319429
base-commit: 88c0896b01bc622a641c2446b661ce915ebd406b
