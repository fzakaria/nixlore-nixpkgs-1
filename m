From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steampipe
Date: Tue, 26 Mar 2024 09:27:33 +0000
Message-ID: <299117.c2019924361@nixpkgs.nixlore.dev>
In-Reply-To: <299117@nixpkgs.nixlore.dev>
References: <299117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299117#issuecomment-2019924361
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My fault, sorry. Just a question for the explanation,
> 
> > 3. Then the staging-next PR was merged with go_1_22 as default:
> 
> Should it then be supposed that a large proportion of Go packages have hash mismatches on master, but are not detected because go-modules are fixed-output derivations?

No problem, thanks for the help :)

I'm not sure if this is already the case on master, but what I do know is that this has happened to other packages like `hugo`, and `steampipe`.

All PRs (not just those of the r-ryantm bot), created before this merge on staging-next (for Go 1.21) and merged now without having a `vendorHash` updated for Go 1.22 are potentially impacted. 

Because [according to @marsam, looks like](https://github.com/NixOS/nixpkgs/pull/296555#issuecomment-2015168794):

> buildGo121Module and buildGo122Module are producing a different vendorHash
