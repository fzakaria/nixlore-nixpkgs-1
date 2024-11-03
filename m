From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 03 Nov 2024 20:50:14 +0000
Message-ID: <353490.c2453572777@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2453572777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to make sure we don’t have a formatting PR without any bikeshedding going on, I would be really happy if we could standardize on 2‐space indentation for our shell files, since our shell in Nix is usually 2‐space indented to match Nix indentation (anything else would look very strange with nested interpolation), and it shouldn’t be harder than necessary to move shell from Nix into separate files; I see no downsides to consistency there.

No objection against 2 spaces from my side, for now I went with 4, because that's what `.editorconfig` already has:

https://github.com/NixOS/nixpkgs/blob/f946d3551215309b94d1fc50ea1b0e8e26ed2e95/.editorconfig#L38-L40

> I haven’t read the implementation here in great detail, but I am highly in favour of the principle. One thing I did notice on a quick skim is that `*.bash` files are getting ignored right now, and we do have some of them. We should either standardize on one extension (and lint against the other in CI?), or process them both.

I guess adding `*.bash` should not be a problem. I wonder about the files **without** extension, though. Could it be that we have any of those, marked as executable with a bash shebang?

> Also, it’s nice to be able to run CI checks locally without relying on pushing to GitHub. It would be good if the logic could be implemented in a script in the `ci` directory that the GitHub Actions workflow calls out to. Things like `nixpkgs-vet` already work like this.

I tried to leave all logic out of it - and it worked quite well. All settings are in config files. Similar to `nixfmt-check`, the CI job prints the command needed to fix this inside `nix-shell`. The commands are either `shfmt -w <path> ...` or `shellcheck <path> ...`. So it's **really** simple to call right now, not sure whether we do need a wrapper for that.
