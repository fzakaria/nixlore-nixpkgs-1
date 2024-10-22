From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Tue, 22 Oct 2024 15:43:21 +0000
Message-ID: <349734.c2429636765@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2429636765
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. Run nix flake update (to update all inputs) by default when --flake is passed

@iFreilicht, I kind of agree and disagree with you on option 2. IMO the example config [you gave](https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2428500303) can trigger this behavior, as I also think this is what most users expect. But e.g. my current workflow expects that machines do not update *any* flake inputs automatically at all. I emphasize this point because you suggested that users can add the `--update-input` options to select which inputs they want to update, without mentioning if it would be possible to avoid all inputs being updated.

Also (assuming I understood correctly for option 2 to be implemented into `nixos-rebuild`), I think option 2 might clash with the existing expectations of users using `nixos-rebuild` standalone (i.e. not as part of the autoUpgrade module), where a flake & its lock file now fully specifies certain input versions, which I think should only be updated when a user requests it manually, without needing users to specify a suppressing option each time.

Hence I would suggest to implement option 1 & 3 in `nixos-rebuild` and then change the `systemUpgrade` module to append the new `--update-all-inputs` option when a new module option (e.g. `.updateFlakeInputs`) is enabled. This new module option can then be enabled by default but can be suppressed by users/sysadmins when needed.

My current update workflow as additional context
For context, my current update workflow (with `autoUpgrade`) is:
- most machines (mostly VMs) are have `system.autoUpgrade` enabled
  - pointing to my Git remote repo (main branch)
  - updating their configuration each day in the night
  - allowing me to postpone configuration changes & nixpkgs updates to the night
- I push changes the remote main branch when I want them to deploy on my machines eventually
- I update (i.e. reference a newer nixpkgs version) regularly after
  - running a set of customized NixOS tests
    - testing specialties of my configurations (i.e. custom modules, which are not yet suitable to be upstreamed to nixpkgs)
  - building the configurations of most machines
  - updating critical machines manually (so I can check for failures right away)
