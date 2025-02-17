From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Mon, 17 Feb 2025 17:02:23 +0000
Message-ID: <381484.c2663664867@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2663664867
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We already have issues with the source-built variant not working with roslyn-ls
> 
> Can you provide a test for this?

It happens when you open up any .NET 9 project with the source-built SDKs in VSCode with the C# extension we have packaged in nixpkgs. It doesn't run the Source Generators because they can't find the runtime assemblies for a lot of things, including but not limited to `System.Collections.Generic`.

I was even investigating to see the differences between `sdk-9_0_1xx` and `sdk-9_0_1xx-bin` but the diff ended up being too large.

Let me see if it still happens with this PR, give me a bit and I'll report back.
