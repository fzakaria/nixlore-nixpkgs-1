From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 14:37:44 +0000
Message-ID: <296134.c2039966186@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2039966186
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nuget-to-nix should already use the nuget.config from the project. Is there a reason you need to specify an external nuget.config instead of just patching the project one?

I guess your point is valid when you run `nuget-to-nix` from within a dotnet solution folder with `nuget.config` which has never worked for me due to some conflict in sdk versioning (I can't remember exactly, but I think dotnet version referenced in the nuget-to-nix was different from the global.json inside the folder). 

With this PR you don't have to provide the path, but can override it if you want, but most importantly it correctly restores packages from a non-standard feed.
