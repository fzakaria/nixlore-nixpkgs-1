From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Mon, 22 Jan 2024 03:08:15 +0000
Message-ID: <282727.r1835568034@nixpkgs.nixlore.dev>
In-Reply-To: <282727@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#pullrequestreview-1835568034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/llvm/llvm-project/issues/64226 is marked as won't fix due to using an EOL and unsupported build system.

other than that -- minor comment to use `relative = "libcxx";` in fetchpatch so the changes to the copy / past code in {pre,post}Patch can get reverted and thus match the other copies in llvm{15,16,git,etc).

finally, i think this will cause a merge conflict with https://github.com/NixOS/nixpkgs/pull/278945 which is in staging-next -- not sure if it is easier to merge this into staging-next or master and deal with the conflict.
