From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio: fails to launch
Date: Mon, 12 May 2025 16:58:45 +0000
Message-ID: <406473.c2873311385@nixpkgs.nixlore.dev>
In-Reply-To: <406473@nixpkgs.nixlore.dev>
References: <406473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406473#issuecomment-2873311385
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I've deduced, the rstudio package did not change at all between the two revisions:
it's `/nix/store/85w3f8263cschapndlfc08svnvh9qxd7-RStudio-2024.12.1+563` for both revisions.

So, I don't know what the problem might be.

Could you do these:
- ensure you have `gdb` installed
- run `coredumpctl gdb`
- run the command `bt full` in there

it should print the backtrace, giving us an idea where things went wrong
