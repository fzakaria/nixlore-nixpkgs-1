From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Sat, 31 Aug 2024 14:45:39 +0000
Message-ID: <337288.c2322921121@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2322921121
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xtofalex These are the points that currently come to my mind.

Hopefully others will correct me if I'm wrong or add more points in case I forgot.

## Fetching dependencies

Nix builds packages inside a sandbox, so it doesn't have access to the internet. As such, you shouldn't use tools that require internet to fetch dependencies while building, like the [Cmake Package Manager](https://github.com/cpm-cmake/CPM.cmake), else we'll have to patch those manually.

Instead, dependencies should be fetched beforehand. For example, with git submodules as is currently the case for `naja-verilog` or as a separate package like with `libdwarf-lite`.

## Stable/Unstable releases

In nixpkgs, we can add an update script to Naja that will automatically check for new releases, update the version and hash and open a PR to get it merged.

Now, although it's also possible to use an update script against the latest git branch, I think it's better to target stable releases instead. That way, only the versions that are ready to be used will be packaged in nixpkgs.

As such, I suggest using [Semantic Versioning](https://semver.org/) for stable releases and adding GitHub CI/CD workflows like the one I used in this PR to verify Nix compilation on each new tag and commit. With this, if the package breaks in the GitHub actions, we can pinpoint which changes were the cause.

## Updating nixpkgs

Nix packages are frequently updated, so Naja might not compile or behave correctly if an updated dependency introduces breaking changes.

In order to detect this with our Github workflows, we will need to update the project's nixpkgs version periodically and build Naja again after to verify that everything still works.

---

I hope this adequately answered your question.

If there is anything unclear or if you'd like to know more then I'd be happy to help again.
