From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Sun, 23 Feb 2025 16:02:40 +0000
Message-ID: <380683.c2676960969@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2676960969
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, slight complication. There are several other hooks that do their own `readlink`s before `no-broken-symlinks` gets called, and those fail silently too, meaning the updated `no-broken-symlinks` never gets a chance to say anything (and its tests fail as a result).

I could fix up each individual one to skip such links, but I'm wondering: Would it be better to split the unreadable-symlink check into its own hook that runs first? That would protect any new hooks that get added later from unreadable symlinks too, instead of them causing silent failures in a different hook's test like they are right now.

If I do go with that approach, would you like me to do it here, or in a new PR?
