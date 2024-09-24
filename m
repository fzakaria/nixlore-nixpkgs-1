From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`libfprint-2-tod1-broadcom`_5.12.018_?= =?utf-8?q?=E2=86=92_6.1.26?=
Date: Tue, 24 Sep 2024 17:18:24 +0000
Message-ID: <343133.c2371875537@nixpkgs.nixlore.dev>
In-Reply-To: <343133@nixpkgs.nixlore.dev>
References: <343133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343133#issuecomment-2371875537
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ahydronous for the heads up.

Just for reference (for myself and for anyone stumbling upon this): The comments where this update request came first up can be found [here](https://github.com/NixOS/nixpkgs/commit/25e042c3d418bf36ea7f662bc3947bb082566fb8#commitcomment-146766841). In a nutshell, it seems that Dell maintains a [launchpad repository](https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/+git/libfprint-2-tod1-broadcom) that contains branches with more recent driver versions than the one on the [Dell/Canonical Web archive](http://dell.archive.canonical.com/updates/pool/public/libf/libfprint-2-tod1-broadcom/) the nixpkgs driver is currently pulled from. That launchpad repository is also what, e.g., Arch Linux [uses for the driver](https://aur.archlinux.org/packages/libfprint-2-tod1-broadcom).

Anyway, a recent update in the Launchpad repository (`upstream` branch) adds a new driver (new dynamic library) with support for new fingerprint devices, specifically those with device IDs `0a5c:5864`, `0a5c:5865`, `0a5c:5866`, `0a5c:5867`. The driver/dynamic library for the old devices (`0a5c:5842`, `0a5c:5843`, `0a5c:5844`, and `0a5c:5845`) remains untouched.

Updating the package to support the new devices should not be much of a problem. But I'd have to see and test whether/which firmware file paths are hardcoded into the driver (a simple `strings <new_dynamic_library.so>` is not as conclusive as it is with the driver for the old devices). Since I don't have access to the new devices, I will need someone who has and would be willing to do a few simple tests with my [experimental fork](https://github.com/pitkling/nixpkgs/tree/libfprint-2-tod1-broadcom-update) for the driver update. Anyone how would be willing can just ping me by responding here.
