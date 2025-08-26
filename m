From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Tue, 26 Aug 2025 00:20:34 +0000
Message-ID: <326335.c3222126857@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3222126857
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, so if we do decide to do the update, we'd need to update from [the `v16.9.0` tag](https://github.com/mono/msbuild/releases/tag/v16.9.0) in `mono/msbuild` to [the `v17.14.13` tag](https://github.com/dotnet/msbuild/releases/tag/v17.14.13) in `dotnet/msbuild`. Or maybe something like [the `v16.11.6`](https://github.com/dotnet/msbuild/releases/tag/v16.11.6) or [`16.9.2` tag](https://github.com/dotnet/msbuild/releases/tag/v16.9.2) doing it step-by-step.

I think I'm a bit lost, but I'm not sure how this would practically help build something like `networkminer`.  We already have msbuild 17.whatever in `dotnet-sdk`, so we could just use that, right?

> When I say it supports net472, I mean it supports it as a runtime i.e. you can run msbuild on .NET Framework. Not that it provides the targeting pack. The targeting pack comes from mono.

I always thought that there was something special in mono/msbuild that made this work.

For now I made a PR to move msbuild to sdk 8: #436941.
