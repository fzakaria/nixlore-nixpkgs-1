From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: nvimRequireChecks and nvimSkipModules for new nvimRequireCheckHook
Date: Sun, 01 Dec 2024 20:56:30 +0000
Message-ID: <360800.c2510248122@nixpkgs.nixlore.dev>
In-Reply-To: <360800@nixpkgs.nixlore.dev>
References: <360800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360800#issuecomment-2510248122
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I feared the number of false positives is concerning. almost 700 lines (and that is without [#352277 (comment)](https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2509823495)) that doesn't bring much in terms of robustness.

Not sure I understand what the comment means. 

This was just pulling out the code changes that were already tested in https://github.com/NixOS/nixpkgs/pull/352277 so we dont cause constant conflicts in the github actions for master -> staging-next -> staging cycle due to the `single file - multiple source` files we have that will be touched constantly with new plugins. Not sure what you mean by false positives, everything currently is a false positive without manual intervention. The upcoming change causes a failure when a lua module throws an error and we need to inspect the plugin to make sure we're providing dependencies and understand what we're providing. 

The linked comment are build failures. What is that in relation to this work?
