From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 16:23:58 +0000
Message-ID: <419015.r3111792107@nixpkgs.nixlore.dev>
In-Reply-To: <419015@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#pullrequestreview-3111792107
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that we should not even add this new option and simply remove the line entirely, because it adds no value over what can be done with `systemd.targets.rescue.aliases = [ "kbrequest.target" ];` (or `systemd.targets.kbrequest.wants = [ "rescue.target" ]`? Not sure exactly what the right way to phrase this is). These `generateUnits` special cases are legacy code and there’s no reason to keep them around.

We have already made a more significant breaking change to this `generateUnits` stuff recently with https://github.com/NixOS/nixpkgs/pull/428972. Especially with the imminent switch to systemd stage 1, I think removing this entirely is a perfectly acceptable level of disruption given the ease of reverting it in a user configuration. However, it needs a release note, and a post in the [breaking changes for unstable thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574) once merged.

I’ll talk to @ElvishJerricco to make sure we’re on the same page about this. Removing our bespoke special cases and aligning with upstream is a good improvement. Sorry that this has been a frustrating experience for you and thanks for pushing for it!
