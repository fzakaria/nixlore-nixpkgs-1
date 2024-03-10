From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Sun, 10 Mar 2024 01:37:39 +0000
Message-ID: <294516.c1987035852@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1987035852
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed 2 more packages, the only difference being that they didn't have `canonicalize-jars-hook` in the first place.

The `processing` package had so many `build.xml` files that I needed to resort to globbing everything called `build.xml` and quietly failing if no replacement is needed. Because every ant script is called `build.xml` I think that this globbing is robust enough.
