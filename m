From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Mon, 04 Aug 2025 01:38:43 +0000
Message-ID: <412768.c3148885049@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148885049
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, though I think it is correct that changing a package’s `meta` previously couldn’t result in rebuilds of that package – unless you count turning a `throw` into a derivation or vice versa as a rebuild, in which case `license` and so on already could (this isn’t totally academic, since it means changing a package’s licence can result in new Hydra jobs with the same costs as everything else the rebuild labels track) – in the case of `meta.mainProgram` specifically, the stronger property of “changing `meta` does not result in rebuilds of any package” already didn’t hold, because of `lib.getExe`; i.e. it already wasn’t safe to change the `meta.mainProgram` of a package with a large reverse closure.

So I think the weakening of the property here is more benign than it may appear. This might be more an argument for lifting `mainProgram` out of `meta`, though. It’s a bit tricky since it also makes sense to consume from the kinds of things that look at `meta` dumps.

(There are also clearly metadata‐ish things like `pname` that do inevitably cause rebuilds… and of course `versionCheckHook` defaulting to `pname` is a horrible hack that does need addressing, one way or the other. Using the same source of truth as `lib.getExe` makes sense to me for that.)
