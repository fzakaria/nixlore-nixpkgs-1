From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Wed, 03 Jan 2024 22:40:55 +0000
Message-ID: <277694.rc1441051557@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1440430312@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1440430312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1441051557
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix

Any software that relies on the `lib/tls` implementation overrides is broken by the glibc change. That includes any version of the nvidia driver that has 2 `libnvidia-tls` implementations.
