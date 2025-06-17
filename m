From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to prepare subPath
Date: Tue, 17 Jun 2025 10:55:28 +0000
Message-ID: <408044.c2979899918@nixpkgs.nixlore.dev>
In-Reply-To: <408044@nixpkgs.nixlore.dev>
References: <408044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408044#issuecomment-2979899918
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l4b4r4b4b4 in my case (on rke2), it's my CSI-driver that tries to mount a subPath and fails. It runs as a separate process (pod/container) with host privileges and ultimately it ends up using `/run/wrappers/bin/mount` on the system, which comes from https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/security/wrappers/default.nix#L258-L273

Even if your problem is with the kubelet (not a separate CSI-driver), I think the embedded kubelet is spawned by rke2 with a separate environment - i.e. not the same PATH as the main rke2 process.

So.. it doesn't help much to try to inject util-linux.withPatches to the rke2 service path or similar.

But overlaying globally - as you do - works.

**EDIT:** Of course, nothing prevents you from trying to overwrite the wrapper :)
