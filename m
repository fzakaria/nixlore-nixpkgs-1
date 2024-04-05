From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 16:25:38 +0000
Message-ID: <296134.c2040212446@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040212446
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True, I thought we were using some nuget command to get the source but we instead just bruteforce it.

We do use the nuget cli to get the sources, rather than parsing the xml.

> Maybe convert nuget-to-nix into a C# program that uses Nuget packages to find the source for a given package? I could work on this if you all agree

The most complicated thing nuget-to-nix currently does is to work around the fact that restore is not deterministic.  I feel like if we're going to invest effort anywhere, it should be in making restore deterministic.

Maybe lets see what we actually need to do to solve the problems in this thread (e.g. authentication).
