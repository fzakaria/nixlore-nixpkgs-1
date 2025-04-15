From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Tue, 15 Apr 2025 18:46:07 +0000
Message-ID: <394028.c2807156047@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2807156047
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Blocking as maintainer. This doesn't properly address the issues previously brought up in #334726.
> 
> Specifically, with this change it is no longer possible to use policies without specifying a package and having it added to the system closure.
> 
> Moreover, the policies that users currently set using `extraOpts` will be discarded by this change and they will not get warned that `package` needs to be set.

Yes, with this change it won't be possible to use policies without specifying a package but that's the whole point of this module (and it's options), similar to [`programs.firefox`](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=programs.firefox). This way users won't need to rely on home manager or other helpers to configure just a simple browser. If users still want the `extraOpts` option I suppose we can have it alongside other options I guess.

Moreover, Like the other guy mentioned, I think we can add release notes entry to show the breaking changes or something similar - I would've done it along with this PR by now but I'm not sure how to, I'm trying to figure it out
