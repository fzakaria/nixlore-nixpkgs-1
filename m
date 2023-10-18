From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 23:00:02 +0000
Message-ID: <261800.c1769531317@nixpkgs.nixlore.dev>
In-Reply-To: <261800@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#issuecomment-1769531317
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`check_run` never seems to get invoked for workflows (and `workflow_run` requires specifying workflows).
Seems that OfBorg will [invoke `check_run`](https://github.com/search?q=repo%3ANixOS%2Fofborg%20CheckRunOptions&type=code), though. OfBorg doesn't run for my fork, so haven't tested this.

Usually OfBorg will be the last check to finish, so it might be alright to ignore workflows. We can also include the workflows, but we need to specify all of them which is a bit error-prone.

I'll still try using `workflow_run` later, just to be able to test this in my fork.
