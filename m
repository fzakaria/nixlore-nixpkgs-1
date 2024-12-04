From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 19:41:48 +0000
Message-ID: <358025.c2518408069@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518408069
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps `nuget-to-nix` can stick around as a deprecated tool and a new `nuget-to-json` can be introduced to replace it?

I think we could just rename `nuget-to-nix` to `nuget-to-json` and instead make a new `nuget-to-nix` that just converts the JSON file to a nix file.

> I guess this still has potential for breaking changes for out-of-tree users of `buildDotnetModule`, since `passthru.fetch-deps` could have an unexpected change in behaviour if it switches from using `nuget-to-nix` to `nuget-to-json`...
> 
> Maybe `fetch-deps` could also decide which to use based on file extension, at least for some transition period?

I think we instead could add a flag to the script `fetch-deps` generates to use `nuget-to-nix` instead of `nuget-to-json` and document this change. Caring about out-of-tree users is good but I don't think we should break our backs maintaining 100% compatibility if the way out is easy enough as adding an extra flag to the command (even more so when it'll reduce complexity on our side for something we plan to deprecate anyways).
