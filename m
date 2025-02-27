From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Thu, 27 Feb 2025 03:11:34 +0000
Message-ID: <380683.c2686743618@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2686743618
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so, thanks. So to summarize what I'm getting from this:

| Symlink type                         | Test type      | Platform     | Action                                                                                          |
| ------------------------------------ | -------------- | ------------ | ----------------------------------------------------------------------------------------------- |
| `dangling`, `reflexive`              | `fail`, `pass` | any          | **Run** - leave these doing what they do now                                                    |
| `unreadable`                         | `fail`         | Linux        | **Skip** (`badPlatforms`) since I can't make a symlink fail that way there                      |
| `unreadable`                         | `pass`         | Linux        | **Run** to make sure the hook isn't totally broken (it won't have anything to report, though)   |
| `unreadable`                         | `fail`         | Darwin/\*BSD | **Run** to make sure we can catch unreadable symlinks                                           |
| `unreadable`                         | `pass`         | Darwin/\*BSD | **Skip** (`badPlatforms`) because even though this hook will be okay, later ones will error out |
| `broken`                             | `fail`, `pass` | any          | **Run** - but leave it only testing `dangling` and `reflexive`, like it does now                |
| **New**: `all-broken` (or something) | `fail`, `pass` | any          | **Run/Skip in the same cases as `unreadable`**, and test for all three types of broken symlinks |

Does that sound right?
