From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: epkgs.treesit-grammars can't find native libraries anymore
Date: Fri, 01 Mar 2024 20:30:33 +0000
Message-ID: <292496.c1973871439@nixpkgs.nixlore.dev>
In-Reply-To: <292496@nixpkgs.nixlore.dev>
References: <292496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292496#issuecomment-1973871439
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, found out that now treesit is loaded after `early-init` but before `init`, and in `early-init` the variable `treesit-extra-load-path` is still nil, that's why the lib is not found. Now need to understand why it started to load so early :)
