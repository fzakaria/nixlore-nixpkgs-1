From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: partially fix cross-compilation
Date: Mon, 04 Mar 2024 03:14:25 +0000
Message-ID: <288465.c1975593513@nixpkgs.nixlore.dev>
In-Reply-To: <288465@nixpkgs.nixlore.dev>
References: <288465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288465#issuecomment-1975593513
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 That is indeed one of the reasons i said partially, but i wanted to get the basic fix turned around. 

sed supports string expressions (which are sometimes passed as cli args) in its own format with affordances for execing other commands. Without a sed expression parser and special-cased knowledge for its parse trees, the simple way to ensure an expression doesn't exec is to run sed with the sandbox flag (which will error if these are present).

Not ideal, but the case is tricky to support.

I'll open an issue later against resholve. (tried to open from on mobile, but it 404ed)
