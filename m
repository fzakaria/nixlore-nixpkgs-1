From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "NixOS Integration Tests: Enable again for darwin"
Date: Wed, 10 Apr 2024 21:23:50 +0000
Message-ID: <303187.c2048459058@nixpkgs.nixlore.dev>
In-Reply-To: <303187@nixpkgs.nixlore.dev>
References: <303187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303187#issuecomment-2048459058
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what the problem really is here. Do you have a link to a log file with more context?
>
> Reverting this is bad because it breaks NixOS intefgration tests for macOS users which work just fine.

The revert was needed because CI would have failed on initial PR and has broken eval on all PRs since it was merged (the original PR was merged before ofborg finished CI checks...)

You need to additionally remove this conditional in your original PR and replace it with `inherit references;`: <https://github.com/NixOS/nixpkgs/blob/4e2ce36aab7183f1d800cd5417cfa3d4d6c72d93/pkgs/build-support/trivial-builders/test/default.nix#L23-L27>

Do please open a new PR that re-adds the systems and fixes that conditional!
