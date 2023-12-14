From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Thu, 14 Dec 2023 05:23:35 +0000
Message-ID: <273059.c1855153918@nixpkgs.nixlore.dev>
In-Reply-To: <273059@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#issuecomment-1855153918
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tobiasBora , I have documented my journey trying to get this to work in this issue here:  https://github.com/NixOS/nixpkgs/issues/238499

I have tried autopatch and manually patching the binary but it always leads to a seg fault when running the program. This seems to match the buildFHS use case, as the docs for this function say it is for binaries that expect an FHS-compatible system. Even though this should be a very simple program but I think the program is not written the best way possible, but even so it is a really good audio sampler player that is really fun to play.

I have done my best to copy this package's methodology: https://github.com/NixOS/nixpkgs/blob/12a0a9da151da0750988c8dd489c5794d7cc7c83/pkgs/development/tools/hover/default.nix

I read your article: https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos

The first time I got it working was with buildFHS, even though I know this is not the first choice, I just really want to get my first package done. Also, if I have to use buildFHS then it appears that I don't need to autopatch.

Right now the VST is not being made available for other programs and only the main binary is being packaged so you can at least run the base program directly.

The only thing I haven't tried is the `wrapProgram` or `makeWrapper` as I am still trying to learn how they work exactly.

I fully plan to rewrite this package in the future to include the VST library linking under `$out/share/{vst, vst3}` but for now I just want to make sure the main program works with this setup.

I fully intend to maintain and improve this package for the foreseeable future.

It appears that the only nixpkgs package that doesn't get patched is `pkgs.xorg.libX11` (see the orginal issue).
If that can be linked directly then it would solve the issue I believe. But I don't know if you can patch a binary without the source code being available.
