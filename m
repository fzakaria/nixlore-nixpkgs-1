From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Mon, 12 May 2025 17:11:23 +0000
Message-ID: <402320.r2833933249@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#pullrequestreview-2833933249
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Given this doesn't work without a writable `$HOME`, this hook should propagate `writableTmpDirAsHomeHook`, but that won't work: this hook inherently depends on setup hook execution order. I don't think doing any `HOME` manipulation in here is a good idea either, as that'll be a footgun if a package needs a writable `$HOME` but removes the hook.

A better solution would be to utilize the fact that you can configure Git's config paths via environment variables, and set `GIT_CONFIG_GLOBAL` to `$(mktemp)`.
