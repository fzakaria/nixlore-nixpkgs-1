From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 03 Nov 2024 20:43:57 +0000
Message-ID: <353490.c2453571051@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2453571051
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure we don’t have a formatting PR without any bikeshedding going on, I would be really happy if we could standardize on 2‐space indentation for our shell files, since our shell in Nix is usually 2‐space indented to match Nix indentation (anything else would look very strange with nested interpolation), and it shouldn’t be harder than necessary to move shell from Nix into separate files; I see no downsides to consistency there.

I haven’t read the implementation here in great detail, but I am highly in favour of the principle. One thing I did notice on a quick skim is that `*.bash` files are getting ignored right now, and we do have some of them. We should either standardize on one extension (and lint against the other in CI?), or process them both.

Also, it’s nice to be able to run CI checks locally without relying on pushing to GitHub. It would be good if the logic could be implemented in a script in the `ci` directory that the GitHub Actions workflow calls out to. Things like `nixpkgs-vet` already work like this.
