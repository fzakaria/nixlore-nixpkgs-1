From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.meta.platformMatch: expand to partial systems without parsed & change some packages to using meta.badPlatforms
Date: Tue, 26 Nov 2024 17:00:52 +0000
Message-ID: <348192.rc1858923693@nixpkgs.nixlore.dev>
In-Reply-To: <348192.patch.4fc63459324c@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev> <348192.patch.4fc63459324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192#discussion_r1858923693
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix

In reply to: https://github.com/NixOS/nixpkgs/pull/357177#discussion_r1857911714

> The list of Nix [platform types](https://github.com/NixOS/nixpkgs/blob/b03ac42b0734da3e7be9bf8d94433a5195734b19/lib/meta.nix#L75-L81) on which the package is known not to be buildable.

How I read this it's underspecified: "known not to be buildable" as in "unsupported", or not buildable temporarily as in `meta.broken`? I was not aware of any other uses of the interpretation that you assign to `badPlatforms` in your PR, even though it's an obvious improvement over `meta.broken` and justified by how correlated the three attributes (`broken`, `platforms`, `badPlatforms`) are. If `badPlatforms` are to be used to denote "temporarily broken", `meta.broken` should be deprecated - correlated attributes are confusing. A change like this could (with extra steps) allow to get rid of ad hoc constructions like https://github.com/NixOS/nixpkgs/blob/470e6e641f412894086b6df2f204847bd3905f17/pkgs/development/python-modules/torch/default.nix#L203-L221 too

How does this PR relate to the "warning system" effort?
