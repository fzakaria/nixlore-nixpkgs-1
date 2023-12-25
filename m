From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Mon, 25 Dec 2023 12:57:38 +0000
Message-ID: <276050.c1868974106@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1868974106
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An updateScript should determine what the latest version is, not expect the user to provide that information. As written there is no point in adding to passthru.updateScript since it will error without those arguments. 

Scripts are generally written to be run from the root of nixpkgs, though ideally they should support being run from anywhere.

Have you read the section in the nixpkgs manual and reviewed other scripts?
