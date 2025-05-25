From: "laineu" <laineu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: segfaults on launch
Date: Sun, 25 May 2025 15:44:56 +0000
Message-ID: <410805.c2907903805@nixpkgs.nixlore.dev>
In-Reply-To: <410805@nixpkgs.nixlore.dev>
References: <410805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410805#issuecomment-2907903805
X-GitHub-Login: laineu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is technically already a known problem with bitwig, which is supposed to be fixed in 3.5.9 (currently unreleased):
https://aur.archlinux.org/packages/bitwig-studio#comment-1025046
https://www.reddit.com/r/Bitwig/comments/1kngbdh/bitwig_and_vulkan_on_archlinux_problem/

the current workarounds are to either use another backend:
`echo skia-gl > ~/.BitwigStudio/graphics-backend`
or downgrade all vulkan packages you have to 1.4.309.0 (vulkan-volk, vulkan-tools, vulkan-loader, vulkan-headers, vulkan-tools-lunarg, vulkan-extension-layer, vulkan-validation-layers, vulkan-utility-libraries), never used nixos so i don't know how to do this.
