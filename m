From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix linux build of dotnetCorePackages.dotnet_8
Date: Thu, 02 Jan 2025 18:58:51 +0000
Message-ID: <370333.c2568230040@nixpkgs.nixlore.dev>
In-Reply-To: <370333@nixpkgs.nixlore.dev>
References: <370333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370333#issuecomment-2568230040
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q. Should pin only as an exception on dotnet 8? Is it a good idea to use latest llvm in general?

We already package too many LLVM versions and would like to get rid of as many of them as we can, so please don’t pin unnecessarily. New compiler versions are generally better when they work.

Ideally we’d backport whatever .NET 9 commit fixes the build on LLVM 19 if possible, but pinning for one version is okay as a last resort.
