From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Mon, 13 Jan 2025 14:02:23 +0000
Message-ID: <363873.c2587187746@nixpkgs.nixlore.dev>
In-Reply-To: <363873@nixpkgs.nixlore.dev>
References: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873#issuecomment-2587187746
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An explainer for the creative folks like me to understand what is going on:

digimend is a package that aimed at enhancing drawing tablet support for linux. It is now no longer supported and right now fails to build.

If you are having this issue, you may want to check if this option in your config is enabled:
xserver.digimend.enable

With it disabled, I can build my system without this build failure. It did not break anything for my drawing tablet as far as I can tell. This may be because some of digimend has been moved into the kernel.

Make sure you can roll back to a previous working state when attempting it, otherwise you may not be able to use your drawing tablet.
