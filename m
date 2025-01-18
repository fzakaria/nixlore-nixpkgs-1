From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sat, 18 Jan 2025 16:31:52 +0000
Message-ID: <374613.c2599778127@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2599778127
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way I can reproduce the issue if I manually enter:
`PS0+='\e]133;C\e\\'`
That tells me that likely you are either not opening gnome terminal from a standard compliant launcher, without any modification, or you have the terminal source `PS0+='\e]133;C\e\\'` after launch.
So for anyone who was not able to reproduce the issue with gnome-terminal v3.54.2 the steps are:
1. open gnome-terminal
2. run `PS0+='\e]133;C\e\\'`
3. echo hello
- **Result: e]133;Chello**

But any modern terminal I tested:
- Alacritty
- Foot
- Ghostty
- Kitty

handles it fine and does not have the issue.
So I would say the issue is with the gnome-terminal implementation and it should be reported to them.
