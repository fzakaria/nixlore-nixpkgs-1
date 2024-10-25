From: "gusgibbon" <gusgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Fri, 25 Oct 2024 11:09:15 +0000
Message-ID: <329527.rc1816491024@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815577098@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1816491024
X-GitHub-Login: gusgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix

I apologize, I worded that unclearly.

What I was getting at is specifically that bashrc environment setup you mentioned, which I believe is the same for both forks. The NixOS module in this PR creates a "ofoam" shell alias to load that bashrc, as opposed to your wrapping technique which places binaries directly in $PATH and loads the bashrc upon execution. I suggest that we decide on one of these two methods for both packages, as currently there would be a NixOS module that only works with the org fork, which I imagine would be confusing to users.

My argument for the shell alias is that it provides much more flexibility if multiple versions are installed, which I imagine is a somewhat common use case given the prevalence of custom solvers/boundary conditions/etc. Additionally it allows for two forks to be used simultaneously. Personally, I use the com fork occasionally for meshing, however as you said this is probably not a typical use case. The shell alias is less intuitive than your approach, however I think the pros outweigh the cons, and considering the OpenFOAM install instructions for other distros guide you through using the bashrc environment setup, I don't think many users would get lost with the shell alias. Regardless, I'm not very opinionated on this, and would be willing to help adjust the packages in either circumstance.
