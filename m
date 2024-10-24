From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Thu, 24 Oct 2024 17:05:40 +0000
Message-ID: <350085.c2435854741@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#issuecomment-2435854741
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And do you know why setting downloadDirPermissions to null makes it 755? I'll add a note about that to the description.

Yes, I explained it [in my previous message](https://github.com/NixOS/nixpkgs/pull/350085?notification_referrer_id=NT_kwDOAULgyLQxMjk1ODUxMjQyNzoyMTE2MDEzNg#issuecomment-2433457590). But please **do not** use `StateDirectoryMode = cfg.downloadDirPermissions;` there's no need to relax 750 since user groups or bind-mounts are a common and more secure way to give access to directories.
