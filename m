From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Tue, 26 Aug 2025 01:28:50 +0000
Message-ID: <326335.c3222238574@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3222238574
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'm a bit lost, but I'm not sure how this would practically help build something like `networkminer`. We already have msbuild 17.whatever in `dotnet-sdk`, so we could just use that, right?

Yeah, I think we can build `networkminer` using `dotnet msbuild`.

I think the only difference between using `msbuild` package versus `dotnet msbuild` from the `dotnetCorePackages.sdk_8_0` is the closure will be larger. `sdk_8_0` includes the .NET runtime, base class library, etc. We'd need `mono` and `sdk_8_0`.

I am okay with that, if it works.

> I always thought that there was something special in mono/msbuild that made this work.
> 
> For now I made a PR to move msbuild to sdk 8: [#436941](https://github.com/NixOS/nixpkgs/pull/436941).

According to the mono 5.0.0 release notes[^1] they are the same:

> Over the past year we have been working to integrate the open-sourced msbuild build tool into Mono. It is now available as part of your Mono installation, and it is the same [MSBuild](https://github.com/Microsoft/msbuild) that is used on .NET on Windows.

[^1]: https://www.mono-project.com/docs/about-mono/releases/5.0.0/#msbuild
