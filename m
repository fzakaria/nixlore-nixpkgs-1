From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Fri, 12 Jan 2024 01:58:01 +0000
Message-ID: <276050.c1888293966@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1888293966
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, about the approach, why not generate one single JSON file for each flutter version with the lockfile, SDK hashes and maybe the GitHub code instead of a few Nix files? buildFlutterPackage already requires one to use lib.importJSON to bring the lockfile to build stuff.

oh yeah. I think it would be a good idea to merge `default.nix` and `pubspec.lock.json` into single json files(maybe named `data.json` or `hashes.json`? Not sure). This will save the update script from trying to convert Python objects to Nix attrsets.

We'd still need to keep the `version/vX_XX/<files>` hierarchy since each version might have a `patches` directory for version specific patches.

> I think someone forgot to update the hash of the darwin tools. It's not hard to miss this as a nix build of flutter on linux will not evaluate the source derivations to darwin. Ideally flutter could passthru a derivation to join it all just to make sure it touches all the source derivations so the hashes are updated accordingly. Can be something like passthru.tests.srcs maybe.

What do you mean by the hash of darwin tools? do you mean like the artifact hashes for darwin? because these are only used after building flutter_tools.

And in general it seems that every dart package is failing on darwin, not related to flutter.
