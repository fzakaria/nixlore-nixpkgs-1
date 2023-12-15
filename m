From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:24:46 +0000
Message-ID: <272380.c1858057593@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858057593
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be sure, we'd have to find a way to check the lockfile (or notify reviewers) automatically.

@fgaz This would have to be part of GitHub CI - ofborg (for example) needs to run the `updateDeps` script and make sure the hash matches. I'll ask on Matrix.

> I thought you can generate the metadata file if it's really needed. Looks like the only info in it is the snapshot version.

@linsui There are 9 snapshots in total in this PR. This adds a total of like 20kb. Compared to the total lockfile size, this is nothing. It's true that it can be generated, but I don't see much benefit in that, as it would have to be generated for every single dependency.

> I'm sad that we're vendoring lockfiles and increasing the size of nixpkgs

@delroth this is the general direction of nixpkgs - when the original build tool provides hashes, use it, when it doesn't, lock the dependencies by ourselves. I do think it's unfortunate that Gradle has such poor support for dependency locking, but it's just a product of the wider Java ecosystem.

> can we also have a default updateScript which works for most of them?

The update script has to essentially do the following - first, run `nix-update` (or any other updater), then if it changed anything, run `updateDeps`. It's better to allow using any updater in place of `nix-update`, what do you think would be a good interface for this? Off the top of my head, I can suggest `gradle.updateScript { inherit updateDeps; }` (with `updateDeps` falling back to a default value if it's not specified)

> I understand JSON makes that annoying. I wonder how tied we are to JSON in this case

We aren't tied to JSON at all, it's just relatively easy to make JSON decently compact. I will add this comment when I collect more feedback (and the wording needs to be decided beforehand, as it's not very easy to update deps.json in all ~20-30 commits).
