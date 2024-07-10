From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Wed, 10 Jul 2024 04:42:39 +0000
Message-ID: <325793.c2219538799@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2219538799
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I am packaging up & testing the execution of derivation, I have used environment variables for the executable’s settings, to turn on & make sure certain debugging flags still work, for setting different prelude/stdlib/other lib locations, etc. since you need to test that execution still works. Until I have packaged it correctly, having a persistent state for these variables is useful as it might take a few days hacking on a toolchain I am unfamiliar with. Doing all testing inside the sandbox is often slow, & it is still worth testing the binary works outside the sandbox too. In other places, I have used `.envrc` to echo critical version numbers to remember the state of this specific project & as others have mentioned, I too have used it for certain API keys. Point being, this is a tool used for the personal environment--much in the same way I would be miffed if someone’s text editor settings were committed & used overriding my own editor somehow to a repository, it feels as if this tool now becomes blocked from my personal usage since I have tracked changes adding a lot of friction & noise with the VCS. …And to what benefit? So users don’t have to run `nix-shell` or have to set up their own, untracked `.envrc` that they do just once. This doesn’t seem like a value add.

RE: lix’s `.envrc.local` & `.envrc.private` (where security implications are in the upstream thread`). A different, also-unresolved [upstream Direnv thread](https://github.com/direnv/direnv/issues/556) is full of mulled-over suggestions, all of which point to leaving `.envrc` out of the repo.

> Initially direnv was designed for my personal usage so I didn't plan that projects would start adding .envrc into their repositories. But I do recognize the need of splitting the private and public .envrc.

When you see projects in say the PHP space using Dotenv + `.env`, `.env` is ignored by the VCS & there is a corresponding `.env.sample` or `.env.example` that can be copied, modified, or left untouched, as main `.env` file both can contain sensitive keys, but is also used for setting your own debug flags/log level--stuff for the individual. This is a simpler solution that does not involve sourcing now multiple files, or branching `if`s, or awaiting a non-resolved upstream issue to be resolved; the simple solution is to just not commit file or code & let folks create it themselves *or* have an example. However, if you had an `.envrc.example` or `.envrc.recommended` with just `use nix` you would see that it’s pretty ridiculous to have lying around a basically empty file with no actual environment variables versus a line in the README that just says “Tip: if you want to use Direnv to automatically execute the Nix development shell run: `echo "use nix" >> .envrc && direnv allow”`--or, you know, leave that out of the docs as users that know Direnv know how to add this already & others may not want to use it or have a different tool & may not appreciate the implicit endorsement of the tool they aren’t using.

This is not also not addressing the scary, big, red, we-will-execute-code-on-your-machine banner you get when cloning the repository for the first time for those with Direnv installed (which I appreciate they ask for consent, +1). Especially if just wanting to read the code or make a documentation fix which does not require the Nix shell, this is a bit of a shock & a distraction. The current behavior might be the experience you would want at some Big.Corp where everyone will be required to consent to the environment, & everyone with repo access will be expected to be developing on the code, but nixpkgs, while big, isn’t Big.Corp where users of many backgrounds/experiences/use cases are paying  a visit & I would argue Nixpkgs doesn’t need to suggest or endorse extra tooling unless required (even if it tooling I like & use daily).
