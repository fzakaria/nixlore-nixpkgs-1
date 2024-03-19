From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vimUtils.neovimRequireCheckHook:_fix_hook_by_ad?= =?utf-8?q?ding_plugin_dependenci=E2=80=A6?=
Date: Tue, 19 Mar 2024 19:55:27 +0000
Message-ID: <297054.c2008005375@nixpkgs.nixlore.dev>
In-Reply-To: <297054@nixpkgs.nixlore.dev>
References: <297054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297054#issuecomment-2008005375
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't  conditionally include the hook since toVimPlugin is called too early. It might be possible to create a fix point but I would rather do it in a separate PR with buildVimPlugin cleanup for instance.
This PR mkaes vimPlugins mre testable and already helped find missing dependencies in those very plugins.
