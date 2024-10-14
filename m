From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Mon, 14 Oct 2024 17:05:12 +0000
Message-ID: <330702.c2411804721@nixpkgs.nixlore.dev>
In-Reply-To: <330702@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#issuecomment-2411804721
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests don’t pass even on Python 3.11:
>
> ```
> E           AssertionError: '<img src="{{ data | default: \'Test & <code>\' }}">' != '<img src="{{%20data%20|%20default:%20\'Test%20&amp;%20&lt;code&gt;\'%20}}">'
> ```
This is due to lxml having a parser difference(see reported bugs peterbe/premailer#72 and peterbe/premailer#294) in version 5.0.0 that breaks premailer. I'm not 100% sure why it does this, but I've confirmed this is the issue(pinning `lxml==4.9.4` passes tests, pinning `lxml==5.0.0` has broken tests with the noted error.)

I'm not sure how to resolve this, but this is definitely the issue.
