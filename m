From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Thu, 15 Feb 2024 14:10:40 +0000
Message-ID: <286134.r1882829680@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#pullrequestreview-1882829680
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifying aspnetcore as runtime is still awkward. Maybe this should be a dedicated flag on buildDotnetModule or something like buildAspnetcoreModule?

I'd go with a dedicated flag:
- Default runtime is the normal runtime
- `buildDotnetModule { runtime = "aspnetcore"; }` selects the aspnetcore runtime
- `buildDotnetModule { runtime = "sdk"; }` uses the SDK as the runtime (used by fsautocomplete, but maybe we can have it use the normal runtime instead)
