From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Thu, 19 Sep 2024 16:45:39 +0000
Message-ID: <337030.c2361577555@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2361577555
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first thing that comes to mind is that I think we should always prefer packages from nixpkgs.  For example, if you're building with the source-built SDK, you should have the source-built packages that go along with it, even if they have the same version as something on nuget.org.  I think this could be important in the future, because we may want to patch the sdk to be more nix-friendly.  It may also be important if people care about `meta.sourceProvenance`.

What you're describing would mostly not interfere with that, except for during `fetch-deps`, when it would (if I understand correctly) be required to pull packages from nuget.org.

I think I'd prefer to explicitly limit the packages pulled in from `sdk.packages`, if the goal is to reduce build closure size.

Is closure size in `fetch-deps` even a concern?  If a package supports all possible platforms (x86/arm*linux/darwin), then it's going to be pulling a lot of stuff from nuget.org that it currently gets from `sdk.packages`.  That could end up being a lot slower.
