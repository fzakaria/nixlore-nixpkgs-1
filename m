From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Fri, 20 Jun 2025 08:20:31 +0000
Message-ID: <391520.c2990239486@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2990239486
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I understand the problem.

First, I want to mention, is that this PR has been released shortly after a new major version of tree sitter (24 to 25), leading to many _broken_ grammars.

Currently, I am trying to update grammars to see if there is any improvement (I believe there will). However, I am unable to build the updating scripts since it takes forever to build on my laptop  `nix-build -A tree-sitter.updater.update-all-grammars` and in my `nixpkgs-reviews-gha` fork (https://github.com/adfaure/nixpkgs-review-gha/actions/runs/15761196726/job/44428085396).

The second changes proposed by @fricklerhandwerk (as an answer to https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-278574826) is instead of having a `broken` attribute, having a `withTest` attribute that enables the tests, and then gradually setting this attribute to `true`.

@kimburgess your help will be greatly appreciated indeed if your PR is merged before, thanks !
