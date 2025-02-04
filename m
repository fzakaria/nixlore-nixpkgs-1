From: "surma" <surma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld: framework not found CoreFoundation when compiling with installed clang or gcc on apple silicon
Date: Tue, 04 Feb 2025 14:06:54 +0000
Message-ID: <306279.c2634075103@nixpkgs.nixlore.dev>
In-Reply-To: <306279@nixpkgs.nixlore.dev>
References: <306279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306279#issuecomment-2634075103
X-GitHub-Login: surma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For folks stumbling over this by googling: In rust-lang/rust-analyzer#18023, OP suggests to uninstall nix which is obviously a bit drastic (albeit correct!) solution.

At least in my case, the problem was that I had installed llvm/clang via nix, because I needed clang 19 (MacOS ships with clang 16). However, that shadows MacOS’s clang which Apple customizes to deal with their special paths, frameworks and libraries, which is why the above error occurs and CoreFramework cannot be found. Removing the clang installed via nix fixed this build issue for me.
