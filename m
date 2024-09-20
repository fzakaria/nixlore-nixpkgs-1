From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Fri, 20 Sep 2024 14:00:03 +0000
Message-ID: <337030.c2363810737@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2363810737
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we start by making something like `dotnet-sdk.packages.${targetPlatform.system}`?  We can map it using the same platforms we put in `dotnetRuntimeIds`.

In that case it'll need to pull in everything when doing `fetch-deps` (assuming the target supports all platforms), but for a build it'll only pull in one.

We could limit it further by having packages opt-in to AOT support, but that might be overkill.
