From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation.cri-o: Enabling the CNI bridge configuration should be an option, not the default
Date: Sun, 11 May 2025 23:24:00 +0000
Message-ID: <406296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406296
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/dda3dcd3fe03e991015e9a74b22d35950f264a54/nixos/modules/virtualisation/cri-o.nix#L151

This line blindly slaps the default config onto crio for handling bridging with the cni0 interface. While its shipped from upstream, this is unlikely to be helpful or desirable to EVERYONE, especially setups with existing CIDRs setup (ie as the container runtime for a kubernetes node).

Therefore, I believe this should be an option - something like `virtualisation.cri-o.customCNIConfig = <config>` or `virtualisation.cri-o.disableCNIConfig = true;` and then the user would supply their own with `environment.etc`.

Currently, `.enable = true;` forces this file making it inconvenient to change. Given that it's not going to work for everyone, I believe there should be an option in the module for this. We could keep it enabled by default to preserve backwards compat.

CC: @zowoq (since you've commited to this recently)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406296
