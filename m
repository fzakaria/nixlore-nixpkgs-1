From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Thu, 03 Apr 2025 11:19:38 +0000
Message-ID: <392018.c2775432703@nixpkgs.nixlore.dev>
In-Reply-To: <392018@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#issuecomment-2775432703
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~after thinking about this for the entire day i've ultimately decided to scrap that idea, and to just unconditionally define a user/group pair. this should be less surprising for users than alternatives. (i.e. only defining those when any instance has `anubis` as both the `user` and `group`.)~~

~~this will mean that there might be an extra unused user sitting around and auto-derived names couldn't be used, but those are minor things which should not affect usage in any way.~~

i think the better approach would be to treat the existing `defaultOptions.{user,group}` as a "normal" `cfg.{user,group}` found in other nixos modules, and apply the usual `mkIf (user = "...")` pattern.

feedback still welcome, i'd hate to change this after it's been merged and break everyone's config.
