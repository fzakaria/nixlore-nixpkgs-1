From: "omajid" <omajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Wed, 21 Feb 2024 15:25:24 +0000
Message-ID: <286134.c1956938698@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-1956938698
X-GitHub-Login: omajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I maintain .NET SDK/Runtime for Fedora and RHEL and I think I can provide some context/answers to some of the questions here.

> There is no default version of dotnet (was 6 before). I'm not sure if this is a good idea. How many places that used e.g. dotnet-sdk would have been portable to other versions?

Not many. We tried using default versions of .NET, and it turned out that there were few benefits to it. Most programs were designed/built/tested with a specific version of .NET. Most program work with newer patch versions of .NET, but not with new major releases of .NET out of the box.

> There is no top-level dotnet-runtime / dotnet-sdk. These may still be useful in some cases?

Same as above - any users who want to install .NET to build/test a program are better off asking for a specific version. It's possible the tools/IDEs don't support the version they want. Or their application needs a different version. It doesn't help that even upgrades in .NET across major versions require the developer/user to take explicit actions to upgrade between versions. And each .NET version has a different lifecycle. The EOL dates are sometimes counter-intuitive too. For example, .NET 9 will EOL before .NET 8.

We decided it was simplest to let users explicitly choose which .NET version they want and when to switch between versions.
