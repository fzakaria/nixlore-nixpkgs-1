From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Tue, 06 May 2025 10:37:23 +0000
Message-ID: <404423.c2854085771@nixpkgs.nixlore.dev>
In-Reply-To: <404423@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#issuecomment-2854085771
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, please use absolute paths to which the user running the command can read and write to.
> > Same goes for the database path in the settings.json
> 
> I tried that but got the same result:
> attempt
> 
`
[2025-05-06T10:22:46.014] [ERROR] server - Error: ENOENT: no such file or directory, open '/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/dirty.db'`

looks like you haven't set a absolute database path in the settings.json in line 209.

A future nix module with appropriate settings options would make this easier.
