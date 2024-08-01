From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Thu, 01 Aug 2024 18:41:44 +0000
Message-ID: <328890.c2263728262@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2263728262
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too sure myself whether this is the right solution, but so far it is the best I could come up with to get it to work in user-space. Concerning the C wrapper: I stumbled upon this only recently, but it has been used in nixpkgs at other places, especially for binary drivers that sometimes contain hardcoded firmware file locations (see e.g., PR #260715). I'm using a similar wrapping library in another PR (#326272), also for a binary driver.

But given that this PR involves granting extra capabilities, it would clearly be good if someone more experienced with such things could take a look at the wrapper library and maybe comment whether this is a reasonable approach.

I wonder whether maybe @robryk might want to take a look at this. Quite some commits on `security.wrappers` originate from him and at least some of them seemingly involved `readlink` and `/proc/self/exe` (see, e.g., PR #251770). I was actually wondering whether it would not be more suitable to have `security.wrappers` make sure that process forks initiated by a wrapped, capability-enabled binary reference the wrapped binary instead of the original binary without the capabilities. But then again, not sure whether there are many other programs that have similar problems like espanso…

---

Concerning making the wrapped, capability-enabled espanso the default on Linux: In principle I would agree. One possible problem: I cannot see an implementation as a package only. The wrapped binary must know the `config.security.wrapperDir` path, so the package for the capability-enabled espanso must depend on the system config. As far as I understand (and I might be wrong, I'm relatively new to NixOS), this means we must use a module. But one could go one step further than my current draft PR and have `programs.espanso-capdacoverride.enabled = true` (or maybe even `programs.espanso.enabled = true`) automatically add an overlay on Linux that ensures that `pkgs.espanso` and `pkgs.espanso-wayland` refer to the capability-enabled package.

Then one should include a comment in the description of `pkgs.espanso` and `pkgs.espanso-wayland` that, on Linux, espanso must be enabled via `programs.espanso.enabled = true` to work correctly.
