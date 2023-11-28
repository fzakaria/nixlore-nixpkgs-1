From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdcron: fix build by correcting a C function conflict in nokogiri
Date: Tue, 28 Nov 2023 19:56:29 +0000
Message-ID: <270725.c1830625892@nixpkgs.nixlore.dev>
In-Reply-To: <270725@nixpkgs.nixlore.dev>
References: <270725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270725#issuecomment-1830625892
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil : I saw your post [on patching ruby gems in a gemset](https://discourse.nixos.org/t/patching-ruby-gems-of-a-nixpkgs-bundler-app-in-an-overlay/5456) and hoped you'd know an easy way I can look at the directory structure of `bundlerEnv` while it is in progress.

The change as it is posted here doesn't work: The build complains that it doesn't know the file that is supposed to be patched. I have generated the patch by backporting the commit linked above to v. 1.10.3, but I have also checked that the structure inside the actual gem from rubygems.org ([here](https://rubygems.org/downloads/nokogiri-1.10.3.gem)) matches that of the Git repository.

Do you have an idea how I can quickly determine what's going wrong? The log output is sadly not much help:

```
building '/nix/store/s63xkjqpvzba1rc9b3fc8sjixqlirq3n-ruby3.1.4-nokogiri-1.10.3.drv'...
unpacking sources
patching sources
applying patch /nix/store/b1s98vdv1sf70dfgikji9jw9d3ipfi36-fix-canonicalize-conflict-with-glibc.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/ext/nokogiri/xml_document.c b/ext/nokogiri/xml_document.c
|index 1d2119c8..c1c87713 100644
|--- a/ext/nokogiri/xml_document.c
|+++ b/ext/nokogiri/xml_document.c
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
```
