From: "TheMuso" <TheMuso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu fails to start when told to use bridged networking.
Date: Fri, 22 Nov 2024 04:17:18 +0000
Message-ID: <311807.c2492843720@nixpkgs.nixlore.dev>
In-Reply-To: <311807@nixpkgs.nixlore.dev>
References: <311807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311807#issuecomment-2492843720
X-GitHub-Login: TheMuso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found the problem to this bug. The qemu-bridge-helper binary needs to be setuid.

I worked it out from looking at the libvirt nix os module, and the libvirt package derivation. When using the libvirtnix os module to set up libvirt and qemu, the libvirt nix os module creates a qemu-bridge-helper security wrapper with setuid set to true. In addition, the custom bridge helper path is set when building libvirt. 

I configured the security wrapped bridge helper binary as per the libvirt nix os module in my flake, and created an overlay to patch quickemu to use the wrapper binary path and it now works for me. This was tested on nix os 24.11.

Quickemu needs to be patched to use a custom bridge-helper path. To properly set this up for the user, a nix os module may also be required.
