From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Mon, 25 Aug 2025 20:26:10 +0000
Message-ID: <326335.c3221636739@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3221636739
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so if we do decide to do the update, we'd need to update from [the `v16.9.0` tag][1] in `mono/msbuild` to [the `v17.14.13` tag][2] in `dotnet/msbuild`. Or maybe something like [the `v16.11.6`][3] or [`16.9.2` tag][4] doing it step-by-step.

`dotnet/msbuild` still supports `net472`, which is the same as what `mono/msbuild` supported. Though the runtime of `msbuild` isn't that important. We could run `msbuild` on `net9.0` and still have it build .NET Framework projects targeting the mono runtime!

[1]: https://github.com/mono/msbuild/releases/tag/v16.9.0
[2]: https://github.com/dotnet/msbuild/releases/tag/v17.14.13
[3]: https://github.com/dotnet/msbuild/releases/tag/v16.11.6 
[4]: https://github.com/dotnet/msbuild/releases/tag/v16.9.2
