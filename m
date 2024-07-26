From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiProlog: 9.2.5 -> 9.2.6, update dependencies
Date: Fri, 26 Jul 2024 08:34:12 +0000
Message-ID: <329891.c2252245436@nixpkgs.nixlore.dev>
In-Reply-To: <329891@nixpkgs.nixlore.dev>
References: <329891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329891#issuecomment-2252245436
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @matko! Thanks for the changes, LGTM for almost all of them but I'd like you to consider if you would be ok with leaving `extraLibraries` in. We can't know in advance all the dependencies users will want to include, and restricting ourselves to a pre-made list of options will force them to fork the derivation instead of just tweaking the variable, which increases friction.

Case in point, in my system I have:
```
(swiProlog.override {
  extraLibraries = [ emacs29 freetype fontconfig jdk ];
})
```
the emacs stuff is needed for the sweeprolog integration, and jdk because I wanted to do a clojure experiment. The point is that we can't know, and leaving it in is relatively harmless. What do you think?
