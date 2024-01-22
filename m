From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 12:56:54 +0000
Message-ID: <282034.c1903954001@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1903954001
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I don't know much about PMIx, but if I understand this correctly, it's a client-server system. Is this PR to reduce the client-side closure-size? For use in containers?

As @SomeoneSerge pointed out, the changes you make (remove-references-to, substituteInPlace) may break things in future updates, so I wonder if there are alternatives.

Is it an alternative to create a second PMIx package, instead, from which the heavy dependencies are removed? I think there exist examples in nixpkgs (see -minimal packages, or *-light).
