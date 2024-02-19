From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk_8: 8.0.101 -> 8.0.201, dotnet-sdk_7: 7.0.405 -> 7.0.406, dotnet-sdk: 6.0.418 -> 6.0.419
Date: Mon, 19 Feb 2024 17:01:56 +0000
Message-ID: <289808.r1888886487@nixpkgs.nixlore.dev>
In-Reply-To: <289808@nixpkgs.nixlore.dev>
References: <289808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289808#pullrequestreview-1888886487
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add `Microsoft.ILLink.Tasks` to the predefined nuget package list in `update.sh` if it's not yet added.

For packages that have had their `deps.nix` updated, it seems like they use multiple SDK versions at the same time. To use the global nuget packages so that they are independant of dotnet version updates, set `dotnet-sdk = dotnetCorePackages.combinePackages [ <list of required sdk packages> ]` for them. Ie. for `fsautocomplete`, set both `sdk_6_0` and `sdk_7_0`
