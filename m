From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 06:07:44 +0000
Message-ID: <293063.rc1550979469@nixpkgs.nixlore.dev>
In-Reply-To: <293063.rc1550751629@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.rc1550751629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1550979469
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

The problem is that the path gets compiled into the consumer of the angle library, so chromium (or libgles, not entirely sure at the moment) directly imports `$libExec/libvulkan` instead of using libdl's resolution algorithm.

So any changes made in the wrapper would have no effect on the loader that is used.
