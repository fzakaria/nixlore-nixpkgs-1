From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Sat, 14 Jun 2025 14:21:06 +0000
Message-ID: <413255.c2972790765@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2972790765
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the "dlopen won't find /usr/lib64/libXYZ.so" problem some more. I think the most reasonable (if unsatisfying) option is to offload that problem to the user, who need to ensure the libraries are visible at runtime. For NixOS, this could be done using nixGL for OpenGL and Vulkan, and `NIX_LD_LIBRARY_PATH` for other libraries.

In NixOS this can probably be abstracted with a module and FHS environment for user-specified packages that should be wrapped, similar to how Steam is wrapped, although I'm not sure. I'll try and implement it after this PR is merged.
