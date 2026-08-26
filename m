From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 26 Aug 2026 06:58:16 +0000
Message-ID: <345652.c5421731404@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-5421731404
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ZeroEcks, thanks for your feedback, let me address your points:

> * It seems TP-Link is halfheartedly renaming this to "Omada Network Application". Now it's half changed everywhere and none of the places packages really care about... but just a heads up. It's very halfhearted, I honestly have no idea if this should be renamed or not based on that.

I've noticed that, e.g. the second last release has the URL `https://static.tp-link.com/upload/software/2026/202604/20260429/Omada_Network_Application_v6.2.10.17_linux_x64_20260428102037.tar.gz` while the last one uses `https://static.tp-link.com/upload/software/2026/202607/20260717/Omada_SDN_Controller_v6.2.14.11_linux_x64.tar.gz` again. The download page itself has the title "Omada Software Controller" and the app currently displays "Omada Controller". So to me it seems that TP-Link also does not know how they want to call it. I've already changed the update script to support both file name variants. I currently feel like going with the package name `omada-software-controller`, because it describes pretty well what it is, but if anyone has a strong opinion about it, I'm open to change it.

> * I use `jdk` (currently v21) instead of `openjdk17`, I would stick with openjdk17, but it seems it's not too sensitive to jdk versions.
> * I also have references to `openjdk17_headless` and it seems that `install.sh` in upstream references it. I think simply swapping from `openjdk17` to `_headless` might be worth a shot if you have not tried it.

Thank you for the hint! I had a look at [these docs](https://support.omadanetworks.com/us/document/13088/) again and they state that _"Controller v5.15.20 and later requires 64-bit Java 17 or later."_, so we can just use `jdk` as you suggested. I've updated the commit already.

> And finally... I see the package.nix takes itself as an input? I don't quite get what that does (or honestly how it works)?

Good catch, it was the old self-reference pattern to access the final package in passthru tests. But I've now converted the package to the `finalAttrs` pattern and use `finalAttrs.finalPackage` instead.
