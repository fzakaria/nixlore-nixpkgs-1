From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnj: 110.95 -> 110.99.6.1
Date: Fri, 04 Oct 2024 22:09:37 +0000
Message-ID: <329975.c2394732848@nixpkgs.nixlore.dev>
In-Reply-To: <329975@nixpkgs.nixlore.dev>
References: <329975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329975#issuecomment-2394732848
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One remaining issue is the use of a timestamp in the build process. There is a call to the SML function `Time.now` during build, which is output on startup. This means that the build is currently not fully reproducible.
> 
> If this is an issue, I could try to add a patch that fixes the date of the version release.

I'm not the maintainer but I think adding a small patch to fix this would be the best. If it must be a time/date it's typically the unix epoch and that is overall pretty straightforwardly clear where it's coming from / since it's in nixpkgs the user can check the path to determine what build it was from nonetheless.
