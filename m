From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Tue, 03 Dec 2024 04:24:45 +0000
Message-ID: <350069.c2513519501@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2513519501
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Little update, managed to get NVENC working myself, although tracking seems to be very delayed by like a full second or two. I had to update my overlay to retroactively include the `"-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}"` flag in the wivrn package and then it would build [it took a lot of testing](https://github.com/Mistyttm/nixos-configs/blob/main/flake.nix). It also doesn't require restarting the service or anything, it just works now.

Edit: looks like the delay was caused by `wlx-overlay-s`
