From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Fri, 13 Sep 2024 15:23:00 +0000
Message-ID: <339412.c2349212745@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2349212745
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We decided that `ld64` should probably depend on a `xarMinimal` that overrides the optional dependencies to `null`, since it has no business reading ext2 images. That will require a `staging` cycle for the standard environment bootstrap.

That would break the circular dependency here by itself, but `macfuse-stubs` could also presumably use a `xarMinimal`. Ideally we would build it from source, though.
