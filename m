From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coppwr: init at 1.5.1
Date: Mon, 01 Apr 2024 10:46:51 +0000
Message-ID: <300649.c2029569182@nixpkgs.nixlore.dev>
In-Reply-To: <300649@nixpkgs.nixlore.dev>
References: <300649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300649#issuecomment-2029569182
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, congratulations on your first commit! Commit messages to nixpkgs have a special format, so the commit messages should be changed as follows.

Are you familiar with git interactive rebase? You can use it to re-order the commits and change the various commit messages. The command is `git rebase -i HEAD~n` where n is the number of commits you want to change, in your case 3, so the command would be: `git rebase -i HEAD~3`. An editor will pop up showing your 3 commits (oldest on top, newest at the bottom) with instructions on how you can change them. Re-ordering is as simple as cutting and pasting the lines. 

Basically you want the maintainer commit to go first. The commit message for that should be "maintainers: add RAVENz46". 

The "create package.nix" commit message should be "coppwr: init at 1.5.1". The "Add Cargo.lock" can either be squashed into the previous commit (since it is part of the package init), or reworded as "coppwr: add Cargo.lock". Generally commit messages to packages should be of the form "package-name: action taken". 

Let me know if you come across any issues.
