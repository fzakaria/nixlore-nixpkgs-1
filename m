From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exhibit: 1.2.0 -> 1.4.1
Date: Wed, 01 Jan 2025 16:05:44 +0000
Message-ID: <369684.c2567062899@nixpkgs.nixlore.dev>
In-Reply-To: <369684@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684#issuecomment-2567062899
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works now but there is a detail.

The app reads the data location using the environment variable XDG_DATA_HOME, which by standard [1] has the default value of `$HOME/.local/share`, which is missing by default and the program has no fallback, which I added by patching it.

The problem, which doesn't happen in Flatpak, is that it doesn't create a subfolder inside there for that, so it assumes that, in this example, ~/.local/share is the root data folder, which causes a mess. And this is not a problem in the flatpak version because flatpak itself does the scoping and stuff not letting the mess happen.

So there is basically the following strategies:
- Let the package the way it's now in this PR, patching a fallback in to the missing variable and allow the mess to happen.
- Introduce a breaking change upstream that creates a scope folder to store stuff in.
- Introduce the subfolder only locally, not upstreaming the change.
- Introduce upstream the fallback value with the subfolder, so behavior on flatpak wouldn't change but in alternative packages there can be this issue.

I, myself, for these utility graphical packages, am prefering to use the flatpak versions because they are directly maintained upstream so I am inclined to basically just give up on this package and suggest people to just use the flatpak version.

What are your thoughs on this?

[1] https://specifications.freedesktop.org/basedir-spec/latest/
