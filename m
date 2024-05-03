From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Fri, 03 May 2024 17:39:31 +0000
Message-ID: <308801.c2093479721@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2093479721
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stellar work, thank you! I haven't looked at the Rust code in detail yet but scrolling over it quickly looked great. (**Edit:** The lack of `unwrap()` gives me a good feeling about the code :)

One thing to keep in mind is the existence of #307562.

Also, pretty much the last thing I wanted to do with Perl STC (apart from getting the sockets to work) was to port the fstab handling to the same logic the .mount unit uses.
The reason is that the .mount handling is newer and uses more sophisticated (if you can call it that) logic to decide on whether to reload or restart.
While this would make both implementations easier (probably only the Rust one since I don't think I will find the energy to factor out a new subroutine in Perl), this would also get my unfinished test cases for fstab handling to nixpkgs. This way, we could make sure that this implementation doesn't introduce regressions and also that it works the exact same as the Perl one.
What do you think about that? The only obvious downside I can see is that this would change the existing stc and I don't think we should rush this before 24.05 branch-off.
