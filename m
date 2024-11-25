From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build go module with pnpm deps
Date: Mon, 25 Nov 2024 11:25:53 +0000
Message-ID: <358844.c2497745508@nixpkgs.nixlore.dev>
In-Reply-To: <358844@nixpkgs.nixlore.dev>
References: <358844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358844#issuecomment-2497745508
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, actually I was misunderstanding how buildGoModule works; the problem isn't so much that pnpmDeps/Root aren't inherited in the `goModules` it's that nativeBuildInputs all are inherited..
I'd "just" need some way to specify that `pnpm_9.configHook` is in nativeBuildInputs for the final package but not for `goModules`

With the current env workaround the build actually runs the pnpm hook twice (once when vendoring the module and once for the actual package build)

@TomaSajt do you know why nativeBuildInputs have to be propagated to the goModules? I'm not familiar with go but if it's just downloading deps and not actually building anything I don't see why it would require any special input (and in your new version I don't see it being propagated)


(and, no, I won't post that in the PR as it has nothing to do with that PR... It's a side effect that it happens to probably fix it)
