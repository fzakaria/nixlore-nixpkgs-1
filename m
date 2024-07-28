From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.10.0-2.24124.2 -> 4.12.0-1.24359.11
Date: Sun, 28 Jul 2024 13:33:08 +0000
Message-ID: <318497.c2254521119@nixpkgs.nixlore.dev>
In-Reply-To: <318497@nixpkgs.nixlore.dev>
References: <318497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318497#issuecomment-2254521119
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the fix for darwin build in the upstream repo is nowhere in sight, could we try a different approach here?

I have [a working example in my personal repo](https://github.com/konradmalik/nixpkgs-extra/blob/12b5e3ef48473aeceba504fcab9136c4461c0ac7/pkgs/roslyn-ls/default.nix) where I install roslyn-ls from the Nuget packages published to [this feed](https://dev.azure.com/azure-public/vside/_artifacts/feed/vs-impl) - those are official Microsoft builds.

This is the same approach that VSCode's C# Dev Kit extension uses to install this server based on: https://github.com/dotnet/roslyn/issues/71474#issuecomment-2177303207

@SuperSandro2000 could we have something like that in nixpkgs? It would simplify this package quite a bit, but the downside is that we would rely on binary blobs published to nuget. On the other hand, we already rely on them when downloading nuget dependencies for any dotnet project.

FYI: my proposition here: https://github.com/NixOS/nixpkgs/pull/330683
