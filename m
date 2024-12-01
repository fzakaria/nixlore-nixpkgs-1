From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Sun, 01 Dec 2024 20:38:55 +0000
Message-ID: <358025.c2510242195@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2510242195
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just think it's the wrong way to fix the `nixfmt-check` problem.  JSON _might_ be the right tool for the job, but that's not really why we're choosing it.  We're choosing it because it's not checked.  If someone decides to add json formatting and checks, we'll be right back in the same place.
> 
> I think it would be better to just make `fetch-deps` format the files.  Some packages already do this in their update scripts.

The thing is that we're generating nix code without even needing it, all of our data is completely static and doesn't actually need to be nix, it's pretty much a data file the same way the SDK info files are JSON.

The standard for lockfile generation is to use whatever the language uses, or in the absence of it, JSON or YAML afaik. 
We're literally generating a lockfile but in nix without needing it, we don't use any of the nix features or anything that actually requires us to output code instead of plain data.
I'd say it's more about fixing a wrong choice instead of carrying on with it.
