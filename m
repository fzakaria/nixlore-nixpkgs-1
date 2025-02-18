From: "jhargraveiii" <jhargraveiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Tue, 18 Feb 2025 21:29:18 +0000
Message-ID: <382169.c2666968340@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2666968340
X-GitHub-Login: jhargraveiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few weeks ago several packages were broken (including cudaPackages.tensorrt) when a dead symlink check was enabled somewhere.

One package that was broken was the canon printer driver which was fixed like this:

```
(self: super: {
      canon-cups-ufr2 = super.canon-cups-ufr2.overrideAttrs (oldAttrs: {
        # Disable symlink checks for the package
        dontCheckForBrokenSymlinks = true;
      });
    })

```
I need to do the same thing for cudaPackages.tensorrrt (until the actual dead sym links are fixed in the install process). My basic attempts have not worked using the template above. Is there a different way to override cudaPackages.tensorrt that will disable these dead sym link checks?

For what its worth here is my [flake](https://github.com/jhargraveiii/nixos)

But I'm convinced this is a general issue caused by the now enabled dead sym link checks. We need (1) a quick workaround and (2) someone to fix the tensortt install so that dead sym links are avoided or minimally, deleted.
