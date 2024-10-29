From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Android Translation Layer
Date: Tue, 29 Oct 2024 13:34:45 +0000
Message-ID: <312040.c2444252390@nixpkgs.nixlore.dev>
In-Reply-To: <312040@nixpkgs.nixlore.dev>
References: <312040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312040#issuecomment-2444252390
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started some work on this, and it looks quite complicated. There's a lot of hardcoded `/bin/bash`, `/usr/local` etc. It has both Java and C# components (each of which are horrible to deal with in Nix). Some dependencies are trying to fetch their own dependencies from the network as part of the build process. `art_standalone` takes a very long time to build and has some undocumented dependencies, which if missing trigger a failure deep in the build process. I think it's at least a week of work if not more.
