From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Fri, 22 Aug 2025 00:40:23 +0000
Message-ID: <390251.c3212579627@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3212579627
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT(TL;DR):** Since everyone is saying what to do, here's what to not do, just in case it can help some newcomer confused as I was 2 hours ago.
 `environment.systemPackages` shall *NOT* contain `kdePackages:sddm`.

**A** longer explanation of _how I ran into this issue_:

I put `sddm` in both `environment.systemPackages` and `services.displayManager`.

The one from `services.displayManager` is what we want. It derives the correct dependencies for finding `QtMultimedia`. The duplicate one from `systemPackages` doesn't inherit dependencies from `services.displayManager.sddm.extraPackages`, but it's this one who gets linked into the environment under such configuration, so when I launch into the environment, naturally this `sddm` can't find the dependencies.
 
How you can figure out if this applies in your case: 
1. You can check under `/nix/store` whether there is a derivation in there which has the correct dependencies. The tool `nix-tree` is quite useful for such inspections.
2. There would be warning about conflicting links during rebuild, but they sometimes gets flushed away by the other output.
3. Alternatively: experiment around with all the `/nix/store/***-sddm-wrapped/bin/sddm-greeter-qt6 --test-mode`.
