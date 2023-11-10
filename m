From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 19:57:31 +0000
Message-ID: <266270.c1806358971@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806358971
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > expert enough with PostgreSQL very much knows how to use initialScript to perform the equivalent of an `ensurePermissions`, leaving users who doesn't know how to use PostgreSQL vulnerable.
> 
> Ha! Actually `initialScript` is not a replacement, because it only runs the first time the DB server is started. So if anything goes wrong, or even just a new services is added, it won't be re-run. So that's actually a huge pitfall in and of itself, and the reason I'm using `postStart` directly in my gist.

Good point, that needs to go into documentation.
