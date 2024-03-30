From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: add feature bands
Date: Sat, 30 Mar 2024 14:47:17 +0000
Message-ID: <299822.c2028093848@nixpkgs.nixlore.dev>
In-Reply-To: <299822@nixpkgs.nixlore.dev>
References: <299822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299822#issuecomment-2028093848
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, maybe possible future idea, for 8.0 we could have runtime_8_0, aspnetcore_8_0, and sdk_8_0_1xx point to the source built and the rest point to binary one

Yeah, I'd like to do that.  The source-built `sdk.packages` still has a problem with cross-compilation, in that it only contains packages from the target 'rid', and the sdk itself doesn't build in cross at the moment.  At some point I'll do more work on cross compilation.  Perhaps we can split those packages up by rid and fall back to the binary ones when in cross.

> Result of nixpkgs-review pr 299822 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

Thanks for testing.  I'll take a look at `roslyn-ls`.  The `dotnet_9` failures are probably just from building preview 1 on preview 2.  I think I'll drop the binary upgrade of 9.0 from this PR while I work on getting 9.0 preview 2 to compile from source.
