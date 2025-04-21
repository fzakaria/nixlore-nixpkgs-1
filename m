From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 21 Apr 2025 17:09:57 +0000
Message-ID: <394444.c2819041502@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2819041502
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming nothing major breaks,

CMake allows projects to set the maximum version of CMake they expect, and emulates the behaviour of old versions as required. 4.0 dropped compatibility with CMake < 3.5, so every project that sets an older version than that will error out. We can override the version, but in that case we’re subjecting projects to every breaking change between their declared version and 3.5, which could cause issues. CMake has been issuing a warning for such old versions for a while, and my experience working across Nixpkgs has been that that warning shows up often enough that it’s going to be a lot of work to get packages building again even if the breaking changes don’t actually break them (silently or loudly).

I do think that it makes sense to just update it in‐place and deal with the fallout, though; better to move the ecosystem forward when we can. It’s just that introducing something like this days before the breaking change deadline will take up a lot of resources that are currently occupied preparing for the release, and risk delaying it. The [staging cycle](https://github.com/NixOS/nixpkgs/blob/6c18fdbbaca6d4b4ae5efb757b1cc75e1fcdf52f/CONTRIBUTING.md#staging) means that we handle a batch of world‐rebuilding and potentially breaking changes in one go, and that if we have insufficient resources to triage and fix things it can delay landing security fixes or making the release deadline. It also means that at some point we call it good enough and merge it in to hit the channels, at which point the effort of fixing remaining issues becomes more distributed, but as we’re about to head into the Zero Hydra Failures effort we generally hope to be decreasing the number of broken things. (Of course we’re always happy to have more people hop on Matrix and help out with staging cycles!)

It would, however, be acceptable to introduce a separate `cmake_4` in 25.05, if there is demand for it from packages or users, and then flip the default and drop the old version in 25.11. Generally we avoid that unless there’s particular reason, since it means additional complexity in package code to support multiple versions or dealing with copy‐paste, and it’s expected that stable releases don’t necessarily have the latest‐and‐greatest software when breaking changes are involved, but if there are sufficiently compelling features of CMake 4.0 that it’d hurt for stable users to not have it then it’s an option. Otherwise, I think it should be okay to land this in a couple weeks’ time; we like to land big breaking changes like compiler updates early in a new release cycle when we can.

BTW, we prefer the structured `(lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")` interface. Other than that the diff looks great to me, thanks!
