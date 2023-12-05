From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Tue, 05 Dec 2023 21:38:52 +0000
Message-ID: <269358.c1841656715@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#issuecomment-1841656715
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fsagbuya it is possible you don't experience the issue because your branch is not rebased onto latest `master`. What `nixpkgs-review` does is to merge the changes ontop of current `master` and then build the new and modified packages of the PR. There was a rather recent `python-updates` branch merge that might have caused the issue I experienced.

Do the rebase using:

```
git checkout master
git pull
git checkout linien
git rebase master
```
