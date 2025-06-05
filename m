From: "terxw" <terxw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2.12 Hash mismatch in fixed output derivation '/nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv
Date: Thu, 05 Jun 2025 05:00:22 +0000
Message-ID: <413965.c2942752552@nixpkgs.nixlore.dev>
In-Reply-To: <413965@nixpkgs.nixlore.dev>
References: <413965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413965#issuecomment-2942752552
X-GitHub-Login: terxw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a successful rebuild on another machine, I started to look for ways to repair my apparently damaged store

Useful advice here:

[empty derivation and can't repair the various wrong store paths, thus blocking nixos-rebuild #11148](https://github.com/NixOS/nix/issues/11148)

Here are the commands with helped after I rebooted


`cat /nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv
sudo nix store repair  /nix/store/kfi57hmpalc82pipbnlznl8j416gzk9y-23_CVE-2024-49504.patch`


Later I found another damaged file, which I again repaired with:


`sudo cat  /nix/store/imw48kx3c06k5pa7788dyg040w6752zv-23_prerequisite_1_key_protector_add_key_protectors_framework.patch.drv
sudo nix store repair  /nix/store/c8fmjixgr2i38841xd26z63pmwn5dpg0-23_prerequisite_1_key_protector_add_key_protectors_framework.patch`

after that I am in the process of finding new errors :)
