From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 04:32:25 +0000
Message-ID: <265375.c1806999583@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#issuecomment-1806999583
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to reintroduce using a temporary prefix. It's not very elegant but switching to a venv creates too many problems with usability and state to be worth it IMO. Nobody had complained about the temporary prefix until some discussion about revamping this anyway.

The disk size of the temporary prefix (12K) vs. a venv (26M) means the shell could be entered thousands upon thousands of times without rebooting (and thus automatic temp file cleanup) before as much disk space was lost anyway.

Would really like to get this in to get the world rebuild over with. The new hook can be iterated on without as much headache. It might be worth it to create a separate PR to remove the old hook before this one.
