From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Tue, 17 Sep 2024 17:22:35 +0000
Message-ID: <336824.c2356494319@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2356494319
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@huantianad possibly.  I found a few others that did the same thing.  It's not really _wrong_ exactly, it's just depending on the user's global nuget configuration.  It's pretty easy to hack around in nixpkgs, and might even be worthy of a shared hook/option.

A lot of projects are explicit about package sources like this: https://github.com/AvaloniaUI/Avalonia/blob/master/NuGet.Config.  Other projects don't even specify a nuget configuration.  In those cases we create a default config which includes nuget.org.

Maybe we should be adding nuget.org when there isn't a `<clear/>` in the root config?
