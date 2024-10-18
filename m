From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 18 Oct 2024 16:13:39 +0000
Message-ID: <342961.c2422814927@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2422814927
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested, minor rebuilds have been separated into a different commit (see #349567).

I kept all the massive rebuilds here, and I did not separate each commit into its own PR because they largely all target the same derivations, ie there are too many common rebuilds to justify separation, as each commit would cause approximately the same amount of rebuilds anyways.

I cannot commit to another cycle of testing, so I will refrain from bumping these drvs again, despite the fact that upstream has new commits. I am also considering removing `unstableGitUpdater` from these drvs, as they seem too volatile to update arbitrarily, given the load of build timeouts -> failures that we've seen.

Furthermore, I am considering dropping myself from maintainer for just these packages for the same aforementioned reasons. I cannot commit myself to building and testing these packages, as my system is simply incapable of such a task, and I think it would be unwise for me to act as maintainer without being able to fulfill such a basic responsibility. This would unfortunately leave some of them orphaned, hopefully other members in the community with an interest can adopt them.

cc @RossComputerGuy @restoration578 I would appreciate if you both could roll with another `nixpkgs-review` on this PR.

_NOTE: I have temporarily kept the `libtatsu` commit here, because `libimobiledevice` depends on it for building. Once the other PR merges, I can drop the commit from here and rebase onto master, whichll have the `libtatsu` init commit._
