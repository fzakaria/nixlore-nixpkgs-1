From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Harlequin fails to start with theme-related error message
Date: Fri, 13 Dec 2024 14:24:18 +0000
Message-ID: <364867.c2541572762@nixpkgs.nixlore.dev>
In-Reply-To: <364867@nixpkgs.nixlore.dev>
References: <364867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364867#issuecomment-2541572762
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious indeed, used to work fine, I wonder when it started to break. :thinking: 

I think maybe the `textual` dep got updated at some point, and current harlequin code is breaking with it.

Commit 9f3d02d510042068aee542cf27e66c1dc919e711 was still working fine. It's textual 0.82.0

While current harlequin on master seems to be using textual-0.86.1. Could be the reason.

It started to fail at this commit [f673b779338786f6553c7118ed1703fa6072260e](https://github.com/NixOS/nixpkgs/commit/f673b779338786f6553c7118ed1703fa6072260e)

You can see the `pythonRelaxDeps = [ "textual" ];`, if I remove it, we get:

```
Checking runtime dependencies for harlequin-1.25.2-py3-none-any.whl
  - textual==0.85.0 not satisfied by version 0.86.1
```

So seems like it's likely that harlequin is not compatible with the textual currently in master. Would likely need to be fixed upstream. A patch could also be added. I don't know much about textual. :thinking: 
I use harlequin from time to time so that bother me too. I can potentially give it a deeper look next week.
