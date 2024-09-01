From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: Added the option to load OpenFX plugins
Date: Sun, 01 Sep 2024 15:08:19 +0000
Message-ID: <338464.c2323385459@nixpkgs.nixlore.dev>
In-Reply-To: <338464@nixpkgs.nixlore.dev>
References: <338464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338464#issuecomment-2323385459
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, I’m curious why one wouldn’t instead set this in their user environment. Particularly as the env var is “standard” and transcends just Davinci Resolve.

When I initially set out to add this feature, I was not aware of the env var.

Not including the env var in the wrapper would mean that the store paths would have to be appended to the environment variable in the global context. I think this could be done via NixOS module? With audio plugins for example, there is no such module, necessitating the addition of a big block of code to the NixOS config [1]. 

Another option would be having to include the plugin via e.g. nix shell, but I think this workflow is more suited to software development. Having all plugins available all the time while editing surely is preferable to needing a shell.nix for every project you work on?

[1] https://wiki.nixos.org/wiki/Audio_production
