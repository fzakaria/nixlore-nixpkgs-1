From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 20:18:32 +0000
Message-ID: <528046.c7633443815@nixpkgs.nixlore.dev>
In-Reply-To: <528046@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#issuecomment-7633443815
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review and for sharing your package, @me-and. I’ve pushed an updated commit that runs the Python integration tests in parallel against the installed git-surgeon binary. That removes the debug symlink and the `$(pwd)` call. The tests use `gitMinimal` and a temporary Git config to set `init.defaultBranch` to main, without requiring a writable home directory. At runtime, git-surgeon still uses the Git on `PATH`.

I also added `installAgentSkills` and `versionCheckHook`, and adapted your patch so automatic update checks are off by default but can be enabled with `GIT_SURGEON_UPDATE_CHECK`. The commit credits you as co-author.
