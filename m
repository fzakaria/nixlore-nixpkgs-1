From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 21:16:45 +0000
Message-ID: <292928.c1975328638@nixpkgs.nixlore.dev>
In-Reply-To: <292928@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#issuecomment-1975328638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are some somewhat strict [rules](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)  about commit messages. the commits need to be:
    `maintainers: add imadnyc`
    `warp-terminal: added passthru update script`

the maintainers needs to come first, otherwise if someone is performing a bisect the eval  will break if they land on the `warp-terminal` change because you are missing from the maintainers file. you'll need to do something like `git rebase -i HEAD~2` reorder the commits and rewrite the maintainer message.
