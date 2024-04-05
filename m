From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 16:25:19 +0000
Message-ID: <296134.c2040211956@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040211956
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `nuget-to-nix` would fail to resolve packages from active `nuget.config` if it has `packageSourceMapping` enabled. The main purpose of this PR to fix this. The path to a `nuget.config` file is required as there is no way to obtain mapping via `dotnet nuget` CLI. 

I have found that the script fails if config was not provided, have fixed it and will update shortly. Would also update the repro to showcase how `nuget-to-nix` fails without config provided.
