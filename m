From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.nodejs`
Date: Thu, 09 Jan 2025 00:59:34 +0000
Message-ID: <372160.c2578983977@nixpkgs.nixlore.dev>
In-Reply-To: <372160@nixpkgs.nixlore.dev>
References: <372160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372160#issuecomment-2578983977
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Node 22 on unstable builds. Probably specific to Node 20, or something else on stable.
> 
> I guess you could use `pkgsi686Linux.nodejs_22` instead if that works on stable too.

After I read this comment, I tried building `pkgsi686Linux.nodejs_22`, and it failed for me. I then tried building `pkgsi686Linux.nodejs` in a VM, and it succeeded.  My host system uses bcachefs, and the VM used ext4. It looks like this is a bcachefs bug, not a Nixpkgs bug. The bug is now reported to the bcachefs project here: koverstreet/bcachefs#813
