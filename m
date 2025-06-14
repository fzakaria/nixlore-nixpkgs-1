From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Sat, 14 Jun 2025 10:49:02 +0000
Message-ID: <413255.c2972609376@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2972609376
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, builds and runs the test suite OK. Also verified there's no longer a nested Nix directory in the result.

Thanks for re-checking! I rebased and squashed the patches in the PR now (no other change).

I've been thinking some more about the "dlopen won't find /usr/lib64/libXYZ.so" problem some more. I think the most reasonable (if unsatisfying) option is to offload that problem to the user, who need to ensure the libraries are visible at runtime. For NixOS, this could be done using nixGL for OpenGL and Vulkan, and `NIX_LD_LIBRARY_PATH` for other libraries.

If that's okay, this should be ready to merge now!
