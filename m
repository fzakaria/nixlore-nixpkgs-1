From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Mon, 08 Jan 2024 11:33:21 +0000
Message-ID: <279487.c1880831135@nixpkgs.nixlore.dev>
In-Reply-To: <279487@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#issuecomment-1880831135
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note: [#167670 (comment)](https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052295282) actually does not work: the sourceDifference.patch file gets deleted by rm -r * in the subshell (yeah shell is weird and surprising, as usual!). Instead, we use mktemp to create a temporary file to store the patch. The downside of this is that the patch size is limited by the size of /tmp.
> 
> If the subshell approach does not work, we should keep the previous approach. Otherwise we introduce a point of failure which is hard to debug actually.

The current solution is almost identical to the previous implementation, but did solve the issue raised by https://github.com/NixOS/nixpkgs/pull/167670#issuecomment-1863164369. I think it would be good to keep it this way.
