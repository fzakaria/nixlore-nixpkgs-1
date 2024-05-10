From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Fri, 10 May 2024 20:39:00 +0000
Message-ID: <310373.c2105243501@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2105243501
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  `repo = pname;` is an anti-pattern, and `finalAttrs.pname` is another.
2. Reuse variables to avoid rec anti-pattern is a legitimate use of `finalAttrs`. The other solution is to use a self-referent attribute set, but many people believe it is too ugly...
3. `src` needs to be overridden. The other solution is to pass `src` as an input, but I don't know why this is not popular enough in Nixpkgs.
