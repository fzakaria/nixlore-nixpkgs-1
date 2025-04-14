From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-runner: 1.6.1 -> 1.8.0
Date: Mon, 14 Apr 2025 17:11:45 +0000
Message-ID: <398130.c2802363230@nixpkgs.nixlore.dev>
In-Reply-To: <398130@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130#issuecomment-2802363230
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the `pubspec.lock.json` needed updating. So I did that manually using the `yq` command mentioned in the docs. It seems wise to include this step in the `passthru.updateScript`.

I'm very new to Nix and NixOS, so I was not fully aware of all the 'automatic' update tools and possibilities. Looking around to see what the other Dart packages did, it seems we can use the same (or very similar) update script as the one used by [protoc-gen-dart](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/protoc-gen-dart/update.sh). So that's what I added in the latest commit. I tested it on the current master branch, and it gives the exact same result compared to what I did manually.
