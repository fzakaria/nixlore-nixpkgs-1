From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Sun, 15 Oct 2023 12:58:08 +0000
Message-ID: <261137.c1763381753@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1763381753
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I thought I'd responded to someone about this but it was @johnrichardrinehart

Basically the upstream lockfile is lacking information and needs to be regenerated (and not a bug on our side), since many registry deps are missing `integrity` and `resolved` fields (which was a known bug in npm in the past but the npm folks decided older lockfiles shouldn't be fixed up automatically...)

A tool like https://github.com/jeslie0/npm-lockfile-fix can fix it, or just deleting both package-lock.json and all node_modules directories and having npm regenerate it should do it too
