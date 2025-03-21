From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo Building Wrong Package
Date: Fri, 21 Mar 2025 12:23:19 +0000
Message-ID: <391726.c2743215779@nixpkgs.nixlore.dev>
In-Reply-To: <391726@nixpkgs.nixlore.dev>
References: <391726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391726#issuecomment-2743215779
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, stop using `nix-env` first off: https://stop-using-nix-env.privatevoid.net

And the correct command would be `nix-env -iA cargo` in any case to select by attribute name rather than the junk logic `nix-env` uses by default. (And upgrading with `nix-env` _is_ broken in the way described here, which is why it's best not used.)

Development tools like `cargo` should be used in the context of a dev shell. You can pick between the options below:

* https://nix.dev/tutorials/first-steps/ad-hoc-shell-environments#ad-hoc-envs
* https://nix.dev/tutorials/first-steps/declarative-shell#declarative-reproducible-envs

Either way, this isn't a nixpkgs issue, just an issue of using `nix-env`.
