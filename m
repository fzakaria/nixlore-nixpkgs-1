From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 20:46:13 +0000
Message-ID: <293063.rc1552413581@nixpkgs.nixlore.dev>
In-Reply-To: <293063.rc1550751629@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.rc1550751629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1552413581
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

That might work, I believe libangle uses `dladdr` on the primary executable to resolve the absolute path. But that might be better saved for some future exploration since it might have other unintended consequences.

If it ends up working it might be worth moving all of the ' fixup' phase into the wrapper since that would be where a lot of the experimental nixos fixes would happen.
