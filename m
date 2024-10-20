From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coyim: add maintainer
Date: Sun, 20 Oct 2024 15:49:55 +0000
Message-ID: <350013.c2425058910@nixpkgs.nixlore.dev>
In-Reply-To: <350013@nixpkgs.nixlore.dev>
References: <350013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350013#issuecomment-2425058910
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Unless I'm missing something, the pull request you linked doesn't explain the reason for `with lib;` being discouraged. 🤔 

As written in the PR, among other reasons I don't have the link for right now, it:
> which allowed it to go unnoticed because of `lib.version` being used instead.

In `meta.changelog` `finalAttrs.version` got accidentally changed to `version`. That "worked" because unexpectedly `lib` has a `version` too and `with lib;` brought it and many other attributes into scope.
Generally it makes it unclear from where something is.
