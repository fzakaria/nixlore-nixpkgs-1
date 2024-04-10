From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Wed, 10 Apr 2024 12:11:13 +0000
Message-ID: <286134.c2047381411@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2047381411
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @corngood With the feature band PR, will we be moving the source build to the band it supports and leave the generic to the latest (binary in .NET 8's case) one?

I'd like to, but there's still at least one problem.  The source-built sdk only has packages for the target rid, and we currently do fetch-deps by restoring for all possible rids, so you end up with a bunch of stuff in deps.nix that wouldn't be there with the binary sdk.  I should probably make an issue to discuss this and possible solutions.
