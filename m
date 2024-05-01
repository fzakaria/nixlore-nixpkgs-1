From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Wed, 01 May 2024 20:33:05 +0000
Message-ID: <308348.c2089088232@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2089088232
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've moved the Ruby bindings to `$out` along with the vim plugins. I've also added `rubyPackages.mail` to `RUBYLIBS`. This works!

![image](https://github.com/NixOS/nixpkgs/assets/22669046/bba84487-14c8-43e0-a8ee-5c90b9119b6a)

There's two issues I'm having with separate outputs: I'm not picking up vim plugins from the separate vim output for whatever reason, but more importantly Nix complains about cyclic dependencies if we reference the ruby output from the vim output, so we'd require duplicating them.
