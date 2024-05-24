From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: uniqify files by inode number before stripping
Date: Fri, 24 May 2024 19:52:14 +0000
Message-ID: <314175.c2130259598@nixpkgs.nixlore.dev>
In-Reply-To: <314175@nixpkgs.nixlore.dev>
References: <314175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314175#issuecomment-2130259598
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built all the way up to Mesa. I did some instrumenting and there are several other packages with multiple hardlinks to strippable binaries that could break like Mesa:
* libdeflate
* automake
* perl
* ncompress
* unzip

I had store optimization disabled so these derivations are doing this themselves.

Also did figure out that this patch as it is is wrong, force push coming once I do some more revision and testing. Didn't want to ping until after it was ready but guess that's already done.
