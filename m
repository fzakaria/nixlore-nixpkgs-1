From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: users.users.root.isNormalUser = true; causes weird eval problem
Date: Sun, 13 Jul 2025 19:05:23 +0000
Message-ID: <424404.c3067247290@nixpkgs.nixlore.dev>
In-Reply-To: <424404@nixpkgs.nixlore.dev>
References: <424404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424404#issuecomment-3067247290
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm a little confused as to what exactly the problem is with the way it works. Your analysis of the issue is correct in that the duplicate `mkDefault` definitions are causing issues, but I don't quite understand _why_ you wanted to enable `isNormalUser` in the first place for root. What were you trying to accomplish that needed `isNormalUser = true` for the root user?~~

EDIT: I think I understand what you're trying to say. You're trying to say that it's weird that setting one module option causes spurious error messages about something completely different that doesn't make obvious sense.

In that sense I agree that this is a problem. I'm not personally sure just how expensive it is for evaluation time to add an assertion, especially because I don't think we can (or should) add assertions for all the possible ways someone could mess up in using a module.

That being said, I do agree that this issue is pretty relevant for clarity because the modules and Nixpkgs in general definitely does suffer in some small areas with clarity issues that can make things really confusing to work with. This issue in particular would definitely be extremely hard to catch without line-by-line diagnosis of a config, which is inconvenient in a larger configuration.
