From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-runner: 1.6.1 -> 1.8.0
Date: Mon, 14 Apr 2025 20:14:45 +0000
Message-ID: <398130.c2802881187@nixpkgs.nixlore.dev>
In-Reply-To: <398130@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130#issuecomment-2802881187
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the error log:
> env: ‘/home/pinage404/Project/nixpkgs/pkgs/by-name/vs/vscode-runner/update.sh’: Permission denied

How did you put the `update.sh` in master? To me this seems like it does not have execute permissions. As far as I can tell, git does have list the file with the correct permissions. I tested this by running `git ls-files -s pkgs/by-name/vs/vscode-runner/update.sh`.

I tested by manually setting the version, hash, and pubspec.lock.json to what is in master and let the update script run using `nix-update --build --use-update-script vscode-runner`. After running, the git diff didn't show any changes (except for the script addition).
