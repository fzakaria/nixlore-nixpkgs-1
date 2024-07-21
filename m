From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Sun, 21 Jul 2024 17:08:29 +0000
Message-ID: <326947.c2241715275@nixpkgs.nixlore.dev>
In-Reply-To: <326947@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2241715275
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did a bit of debugging:

`apps.json` from 29:
```
$ jq < apps.json '.[]|select(.id=="contacts").releases|.[]|.version'
"6.0.0-rc.1"
"6.0.0-alpha.1"
"6.0.0"
"5.5.3"
"5.5.2"
"5.5.1"
"5.5.0-rc.2"
"5.5.0"
```
We'll always get the RC here even though there's a 6.0.0 out already.

I'm pretty sure that's the case that https://github.com/helsinki-systems/nc4nix/pull/5 is fixing. I'm not sure though how nightly versions appeared here, perhaps a bug (cc @onny).

---

First and foremost, this is clearly a regression from this fetcher.
And I'll ask again: did anybody bother to investigate what was wrong with nc4nix? Have we ruled out that somebody did - against all best practices - force-push an app release?
I don't want to throw out a fetcher written in a real programming language over this.
