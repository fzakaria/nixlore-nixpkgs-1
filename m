From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix virtio-gpu display issues
Date: Tue, 02 Jan 2024 16:26:51 +0000
Message-ID: <277796.rc1439612394@nixpkgs.nixlore.dev>
In-Reply-To: <277796.patch.fa0da2dc962e@nixpkgs.nixlore.dev>
References: <277796@nixpkgs.nixlore.dev> <277796.patch.fa0da2dc962e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277796#discussion_r1439612394
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -133,6 +133,12 @@ stdenv.mkDerivation (finalAttrs: {
>        sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
>        revert = true;
>      })
> +    # Fix display issues when using virtio-gpu on 8.2.0 https://gitlab.com/qemu-project/qemu/-/issues/2051
> +    (fetchpatch {
> +      url = "https://gitlab.com/qemu-project/qemu/-/commit/9d5b42beb6978dc6219d5dc029c9d453c6b8d503.diff";
> +      sha256 = "sha256-NknkH/gFTsMcdq8/ArwM4+qrpU+ZHd+xVMFUuMJTtf0=";
> +      revert = true;

Unless I'm missing something, the issue linked says that this is the fix for the issue, not the cause.  So why is it being reverted?
