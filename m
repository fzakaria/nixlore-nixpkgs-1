From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: arguments cannot be passed to compositor binaries
Date: Tue, 17 Jun 2025 16:35:16 +0000
Message-ID: <417468.c2981049035@nixpkgs.nixlore.dev>
In-Reply-To: <417468@nixpkgs.nixlore.dev>
References: <417468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417468#issuecomment-2981049035
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean @rachitve6h2g, you have found the underlying issue. 
Personally, I don't think that you should "abuse" `binPath` to include options, but if you are already doing it, you could prefix your command with `--` to solve your issue.
We _could_ prefix `--` before `binPath` but that is kinda overloading the variable.
Maybe we want to add an explicit `binOptions` or similar as well?
