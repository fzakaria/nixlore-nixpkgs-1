From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 05 Dec 2023 19:07:32 +0000
Message-ID: <269551.c1841454659@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1841454659
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I personally think we should avoid duplicate information when possible. In this case especially because nix.dev and the error message can easily get out of sync. So I'd prefer having more or less just a link to nix.dev in the error message.

But isn't it sometimes interesting to have out of sync messages? For instance if in NixOs 24.11 they introduce a new `nix.new-ld` option, then someone running NixOs 23.11 would get an error when enabling this option. Which means that we would need to add in the page "if you run XXX if you run YYY" which makes it quite unclear for the user. In my opinion, a simple message specific to your own NixOs version that you can easily copy/paste seems simpler for the user… and updating nix.dev once in a while does not seem too hard either, especially if we add comments in the source saying "make sure to update this other message". (@Atemu I checked, and the message is small enough to be read without scrolling on usual terminals. But I agree that the part on how to create a package is maybe not necessary.)

Also, I guess we should at some point put a full documentation for packaging binaries ([my own "doc"](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos)) and generic derivations ([my other own "doc"](https://unix.stackexchange.com/questions/717168/how-to-package-my-software-in-nix-or-write-my-own-package-derivation-for-nixpkgs)) Would this mean that we would have 3 pages in nix.dev:
1. the small error message
2. the long doc "how to run binaries"
3. the longer doc "how to create derivations"
? By the way, would you like me to submit the above answers I wrote to nix.dev (the one for generic derivations is more polished, I would certainly need some work to make the second doc less messy), or do you prefer to come up with your own (or maybe another one is already in the process of being written?).

(Oh, I just realized that nix.dev is now official? Good to know!)
