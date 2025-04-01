From: "darkylein" <darkylein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init module
Date: Tue, 01 Apr 2025 10:07:33 +0000
Message-ID: <338059.c2768855588@nixpkgs.nixlore.dev>
In-Reply-To: <338059@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059#issuecomment-2768855588
X-GitHub-Login: darkylein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So first thing, I did not intend to do any duplicate work, the basic structure of the LACT module was already there.

Here you can check out my LACT [module](https://github.com/darkylein/nixpkgs/blob/lact-0.6.0/nixos/modules/services/hardware/lact.nix).

Since LACT is not an AMD only tool anymore, to not confuse Intel and Nvidia users, the description of LACT's enable option and daemon and the name of gpuOverclock option is adjusted to sound more generic.

The module addresses the migration and symlink errors mentioned above and adds type validation and defaults for the LACT config.

The following options are not implemented yet. See this [config example](https://github.com/ilya-zlobintsev/LACT/blob/90095de1bc9743db9727408361c63ecfef020d16/docs/CONFIG.md) for reference. Most of the option descriptions are adopted from their docs.

- [ ] pmfw_options
- [ ] custom_power_profile_mode_hueristics
- [ ] power_states
- [ ] gpu_clock_offsets & mem_clock_offsets
- [ ] current_profile
- [ ] config options which require LACT 0.7.0
