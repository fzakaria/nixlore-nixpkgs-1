From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: skip ls with acl test
Date: Fri, 18 Apr 2025 14:51:27 +0000
Message-ID: <399751.c2815589538@nixpkgs.nixlore.dev>
In-Reply-To: <399751@nixpkgs.nixlore.dev>
References: <399751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399751#issuecomment-2815589538
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is the related content:

> 
> ## coreutils
> 
> coreutils added a new test ls/acl.sh which doesn’t work right without setfacl support. And this took me a while to figure out why this was a problem.
> 
> 1. Lots of other coreutils tests are about access control lists, and they haven’t bothered us.
> 2. Those old are written so that they skip instead of failing if there’s no access control list support.
> 3. This new test is also written that way.
> 4. But actually it’s written subtly wrong. It uses require_acl_ instead of require_setfacl_. BTW, if someone could tell the team (https://lists.gnu.org/archive/html/bug-coreutils/), that’d be great.
> 5. When require_acl_ decides whether or not to skip, it only checks that the setfacl program is present, not that it works.
> 6. But setfacl does work, you can run it on Glitch just fine.
> 7. In fact you can have Nix not delete the failed build directory and go in there and run the failed tests, and it passes just fine.
> 8. But the Nix build of coreutils fails every time.
> 9. You can use nix-shell to run the build interactively step by step.
> 10. And when you do, it builds fine.
> 11. It turns out Nix runs builds with seccomp that prevents setxattr ([nix/src/libstore/build/local-derivation-goal.cc at 2.18.1 · NixOS/nix · GitHub](https://github.com/NixOS/nix/blob/2.18.1/src/libstore/build/local-derivation-goal.cc#L1670)).
> 12. It turns out setfacl is implemented on Linux with setxattr.
> 13. It turns out that seccomp works on Glitch.
> 
> So anyway, I added a patch to fix the require_acl_ to be require_setfacl_, and now the test gets skipped like all the other acl-related tests. The resulting ls program works fine.
