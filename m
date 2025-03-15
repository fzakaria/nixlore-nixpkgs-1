From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Sat, 15 Mar 2025 00:48:05 +0000
Message-ID: <388834.c2726071408@nixpkgs.nixlore.dev>
In-Reply-To: <388834@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#issuecomment-2726071408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My only thing concern beeing the `assert`preloads eager evaluation of specialArgs to all submodule evaluations.

I believe `evalModules` is already strict in `specialArgs` for all practical purposes, so the strictness part of strictness seems to be covered. Not sure about the eagerness part of strictness. It seems that we've lost the evaluation report, which was fairly useful for assessing changes like this (after adding a factor 5× to the percentages). We really should have something like that back.
