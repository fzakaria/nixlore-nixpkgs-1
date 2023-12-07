From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Thu, 07 Dec 2023 16:44:32 +0000
Message-ID: <271288.c1845681425@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1845681425
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _might_ be incompatible with `+JPperf map`, though I am not sure of it. It drops absolute paths in debug tuples but leaves them there as relative paths, so it is possible this means you can no longer map all the way back to the original source file. That said, folks weren't relying on absolute debug paths without rebuilding on their own machine anyway -- I observed some of these debug paths (coming from Nixpkgs) as having absolute paths for the maintainer's computer, not my own, so downstream couldn't use that full path for anything useful regardless.
