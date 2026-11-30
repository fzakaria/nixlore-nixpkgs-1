From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Mon, 30 Nov 2026 20:23:05 +0000
Message-ID: <394610.c7290827745@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-7290827745
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit that instead of rewriting the files, it just automatically adds the files to `propagatedBuildInputs`. Not ideal as it could break in an environment with multiple versions of the same library in a build closure. But that is already true today. 

The alternative to continuing is adding [a patch that disable pkgconf's path detection in files](https://github.com/RossSmyth/pkgconf/commit/8edbce5b488f695114a8a0868df6319491c370c4.patch). pkg-config has some bug that makes it unable to work. But that doesn't seem great to produce pkg-config that are not compatible with upstream pkgconf.
