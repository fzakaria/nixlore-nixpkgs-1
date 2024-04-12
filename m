From: "zefrof" <zefrof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Fri, 12 Apr 2024 02:14:39 +0000
Message-ID: <286503.c2050843946@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-2050843946
X-GitHub-Login: zefrof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the best place to mention this, but it seemed more relevant here than in a new issue.

Something that I feel isn't handled well by overriding is Add-ons. Some add-ons, such as [this one](https://github.com/jumoog/intro-skipper), dynamically inject code into the web files. For example the linked intro skipper add-on injects at least one `script` tag into `index.html`. Overriding `index.html` seems like bad practice to me since _what's_ injected _where_ could change.

Guess I could override the output of the `jellyfin-web` package, but as mentioned by @nu-nu-ko above that feels messy. Open to suggestions if anyone has ideas.
