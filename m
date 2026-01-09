From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage containers can't runt nix-friendly `#!/usr/bin/env bash` script
Date: Fri, 09 Jan 2026 06:51:43 +0000
Message-ID: <373143.c3727458762@nixpkgs.nixlore.dev>
In-Reply-To: <373143@nixpkgs.nixlore.dev>
References: <373143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373143#issuecomment-3727458762
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just rummaging about this trying to get a `streamNixShellImage` working in GitLab CI.
The image comes with `Env:PATH` set but not for all the packages in the image. I can see that `cmd` is set to run with an `rcfile` that in turn calls a `$stdenv/setup` file that generates the full `$PATH` necessary to use all the packages.

I think perhaps a nice solution would be to set the image `Env:PATH` variable in full with the Nix store locations?
