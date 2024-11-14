From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Thu, 14 Nov 2024 23:45:55 +0000
Message-ID: <352727.c2477640583@nixpkgs.nixlore.dev>
In-Reply-To: <352727@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#issuecomment-2477640583
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pass the failing derivation into another test that can assert it failed in the expected way.

it would be better but this should work as is, without needing to check for the failure.

> Though maybe document it somewhere?

Issue is this appears only in the unstable wrapper. Neovim being popular we've tried to maintain compatibility with the old wrapper to not break configs. I think the new wrapper is better enough than the old one so we can switch. It is something to approach carefully though so let it be for 25.04. 
I really want to have the doc generated from code as well so I've opened https://github.com/nix-community/nixdoc/issues/137 . 

I would like to use this PR feature to update the neovim tests so I am going to merge even if it means disabling the doCheck test. I've opened https://github.com/NixOS/nixpkgs/pull/355953 for a fix to enable the test.
