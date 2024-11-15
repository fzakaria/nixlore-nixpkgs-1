From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Fri, 15 Nov 2024 03:09:01 +0000
Message-ID: <354543.c2477864720@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2477864720
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised that there are so many font families per font tarball, so on a 2nd thought, I'm not sure it is worth it.. Even with this information in the passthru, I don't think it'd help anyone use it for other configuration files.

Maybe
```nix
with builtins; filter (p: elem "<font family>" p.families) (attrValues pkgs.nerd-fonts)
```
could help?

> I'm not sure whether a Ruby script is easier to maintain etc in comparison to a JS script :). Why did you decide to change it? Also, the role of the --local* flags is not clear to me at the moment.

QuickJS is so poor in shipped libraries, while those of Node.js and Bun usually have syntactic noise of asynchronousness. Also, the JS syntax in general is not much saner than that of Bash to me. Despite this, I have no strong preference on Ruby. In fact, I learned Ruby ***in Y minutes***™ (not from that very website, though) just for this script, 'cause it is the only thing I could find

- Standardized,
- (Somehow) widely accepted (it remains # 17 in [TIOBE](https://www.tiobe.com/tiobe-index/) in spite of its decline during recent years),
- Batteries included,
- Relatively sane in syntax (compared to Python that is not very functional, and JS that has too many special cases and noises),
- Has a small closure size in Nixpkgs.

I won't mind if you have a better choice. :)

As for your proposal and #355681 ... In my opinion it is such an over-kill to add a new "scope" to `pkgs/top-level/` just for dealing with auto-generated fonts from a monorepo. Now that people have accepted `emacsPackages` that has no descriptions except for those manually maintained, and `nodePackages` that doesn't care the guideline too much, I don't find it worthy to maintain each font package separately. Maybe a function that transform the upstream descriptions and licenses to ours would be better. Certain communication with the upstream about _their_ schemas is needed, however.
