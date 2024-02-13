From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] buildDotnetModule fails to publish with `-p:PublishAot=true`
Date: Tue, 13 Feb 2024 09:59:39 +0000
Message-ID: <280923.c1941010213@nixpkgs.nixlore.dev>
In-Reply-To: <280923@nixpkgs.nixlore.dev>
References: <280923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280923#issuecomment-1941010213
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it works for me. Can you try to generate `nugetDeps` files using something like this: 
```
dotnet restore some.fsproj --packages packages -p:PublishNativeAot=True -r:linux-x64
nuget-to-nix packages > deps.nix
```
