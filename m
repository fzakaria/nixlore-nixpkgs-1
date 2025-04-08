From: "mknudsen" <mknudsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind fails to build on macOS
Date: Tue, 08 Apr 2025 10:02:13 +0000
Message-ID: <394843.c2785905936@nixpkgs.nixlore.dev>
In-Reply-To: <394843@nixpkgs.nixlore.dev>
References: <394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394843#issuecomment-2785905936
X-GitHub-Login: mknudsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have any Darwin machines that I could test on, so no plans from my end.

I'm happy to test if that helps, the software in general is available for macOS. My hope was one could disable valgrind for the build and get rid of webkits DRM dependency, but I'm not fluent enough in nix and the specific builds to do that on my own.
 
> What confuses me, portfolio is listed as x86 linux, so you are building that with unsupported system flag?

Good point! Looks like I added `allowUnsupportedSystem = true;` that to my `~/.config/nixpkgs/config.nix` at some point. Lots of officially unsupported packages work just fine on macOS but I'll stick to explicitly overriding the plaform settings for those.
