From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Mon, 20 Jan 2025 16:44:39 +0000
Message-ID: <365726.c2602874786@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2602874786
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the problem, but it was only because I happen to come across this post:
https://discourse.nixos.org/t/installing-sweethome3d-makes-flatpak-run-segfault/48177

For some reason installing `sweethome3d.application` (from the nix packages) a while back was the caused of segfaults for running Flatpaks on my system. I can confirm removing the Sweethome 3d application allows my Flatpaks to run normally again.

Ironically, I installed Sweethome 3d as a Flatpak to avoid this problem in the meantime.

Maybe [Edward Tjörnhammar](https://github.com/edwtjo) <[ed@cflags.cc](mailto:ed@cflags.cc)> can help look into why `sweethome3d.application` and Flatpak nix packages conflict in this way.
