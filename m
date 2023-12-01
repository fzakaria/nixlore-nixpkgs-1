From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doge: move to pkgs/by-name & 3.5.0 -> 3.6.0 & add patch adding a small doge
Date: Fri, 01 Dec 2023 14:02:13 +0000
Message-ID: <267244.c1836168824@nixpkgs.nixlore.dev>
In-Reply-To: <267244@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244#issuecomment-1836168824
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think that's needed as long as the commit message mentions the change to `pkgs/by-name`.
> 
> welp

Well, well, well...

The new packages *usually* can be included to the new hierarchy without much issue. There are some exceptions, like Python libraries and QT5 packages.

The old packages will be automagically migrated, so at least in principle it is not needed to migrate them. Indeed it is not encouraged to migrate them manually. The migration is slightly allowed in cases of refactoring, code cleanup or version bump.

That being said, I believe we should treat the migration to by-name as _experimental but almost production-ready_. 

If, by any reason, a specific by-name migration triggers a "hidden bug", then it's better that that migration of files stay separated in its own commit. In the best case such commit can be treated as a good commit for bisection, in the worst case it can be treated as a bad commit for bisection.

On the other hand, mixing commits generate a bigger and more complex commit, requiring a more laborious bug-catching.
