From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 20:25:46 +0000
Message-ID: <358025.c2518490668@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518490668
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But my main point was that detecting a sibling file would only work if one already exists; i.e. a `deps.nix` was already generated in the past.
> 
> Either way, I don't think it's too important for initialising a new package to also support .nix files. If someone tries to use `deps.nix` with the new json `fetch-deps` in a new package they should notice fairly quickly 🤞

I'd consider this a non-issue, if someone *really* needs to initialize their new package with a `.nix` file they can go through the effort of converting themselves.

> If the `nugetDeps` file doesn't exist, that should produce reasonable error messages already, right?

I think it does, but can't remember, what I usually do is `touch deps.nix`, `nugetDeps = ./deps.nix` and then `$(nix-build --no-out-link -A pkg.fetch-deps)`.

EDIT: It used to, but we changed it to not error on that so that people can bootstrap it even when the file doesn't exist.
