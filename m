From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Tue, 26 Aug 2025 01:39:01 +0000
Message-ID: <326335.c3222255203@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3222255203
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I think we can build networkminer using dotnet msbuild.

I had a go at this.  First thing I hit was `TargetFrameworkRootPath` wasn't being set automatically in certain projects (e.g. NetworkMiner.csproj).  I think maybe just the old-style projects?  I hacked that in, and then I hit:

https://github.com/MicrosoftDocs/visualstudio-docs/blob/main/docs/msbuild/errors/msb3822.md

I'm not really motivated to put any more work into it right now, but it would be handy to have better support for these old projects.  We can start a new PR for that if/when one of us wants to investigate some more.
