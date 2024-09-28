From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 17:49:09 +0000
Message-ID: <344940.c2380846964@nixpkgs.nixlore.dev>
In-Reply-To: <344940@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#issuecomment-2380846964
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any risks to introducing this as a default for existing users? Should we put the `POWERDOWNFLAG` default behind a `stateVersion` check?

I guess a risk could be if the UPS firmware is broken and turns power off immediately, instead of waiting a few seconds? But the system should have unmounted all the normal filesystems by then, so I don't think it should cause any damage.

But maybe I should write a release note entry and mention the POWERDOWNFLAG = null as a way to keep the old functionality?
