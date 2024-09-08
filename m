From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdgpu: add kernelModule.patches option
Date: Sun, 08 Sep 2024 09:00:37 +0000
Message-ID: <321663.rc1749147163@nixpkgs.nixlore.dev>
In-Reply-To: <321663.rc1649641594@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev> <321663.rc1649641594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663#discussion_r1749147163
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-kernel-module.nix b/nixos/modules/services/hardware/amdgpu-kernel-module.nix
> @@ -0,0 +1,42 @@
> +# TODO there should probably be a generic mechanism to patch any in-kernel module like this

> Also, the initial goal of this, that being the capability issues, should really be fixed somewhere at a higher level (possibly in bwrap itself even?)

See https://github.com/NixOS/nixpkgs/issues/217119

In short:
Applications inside of user namespaces can never have effective file capabilities. This is just a design decision of the kernel. There have been numerous attempts to move away from capabilities specifically for high priority DRM contexts (which is what SteamVR needs) but none of them have made it into the kernel yet.
