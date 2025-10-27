From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Mon, 27 Oct 2025 18:06:36 +0000
Message-ID: <294329.c3452646202@nixpkgs.nixlore.dev>
In-Reply-To: <294329@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#issuecomment-3452646202
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron It turns out to be possible to decide on the base constructor dynamically, given that they are based on the same ancestor constructor. The glitch is that it can only be decided *once*, i.e., `<pkg>.overrideAttrs` cannot change the decision.

Here's the reasoning:
https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3448846178

BTW, we need to fix the hideous `owner` and `repo` passing and some more stuff before `fetchFromGitHub` can be reconstructed with `lib.extendMkDerivation`.
