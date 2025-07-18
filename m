From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Fri, 18 Jul 2025 05:25:57 +0000
Message-ID: <425529.c3086820737@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3086820737
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, I don't understand why fontconfig is suddenly explicitly needed. It's in the buildInputs of the original OpenJDK and used to work, but now suddenly doesn't? It's just weird.

See my PR - but in short: It was always explicit, moving to structured attrs had an unintended side effect though. The OpenJDK package explicitly sets `-lfontconfig` via `NIX_LDFLAGS` in its `env` block. Now, since the environment variables were moved to `env` block in this package, the block from the OpenJDK package got overwritten entirely, so now suddenly there was no `-lfontconfig` anymore.

As for the reason why its there in the first place: OpenJDK seems to use `dlopen` to load fontconfig, and the `-lfontconfig` is a bit of a hack to make it reference it at link time (ideally this would only be applied to `libfontmanager.so`, but after fiddling around with `patchelf` I couldn't get that to work)
