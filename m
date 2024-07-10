From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 10 Jul 2024 10:25:22 +0000
Message-ID: <308283.c2220125732@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2220125732
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I don't think my thoughts on this matter. But for what it's worth: I don't think shell completions or man pages matter enough when cross compiling to warrant any kind of complexity.  [This](https://github.com/NixOS/nixpkgs/pull/316749/files) kind of change is the largest amount of complexity I'd be willing to invest.  I'm even preparing a PR that adds `canExecute` to a larger batch of packages (around 70).  [Edit:] [here](https://github.com/NixOS/nixpkgs/compare/master...jcaesar:fork2pr-nixpkgs:pr-13)

If anything, I'd like to see a generic solution that prevents any kind of accidental execution of ~~target~~host binaries in a cross build, to avoid reproducibility problems from binfmt_misc. But I can only think of ptrace hacks (or patching bash, if we only want to catch this being done from nix build scripts. Or VMs.), not ideal.
