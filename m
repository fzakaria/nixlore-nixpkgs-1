From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: pass nativeBuildInputs to npmDeps (for patch phase)
Date: Wed, 02 Apr 2025 11:41:33 +0000
Message-ID: <383683.c2772295420@nixpkgs.nixlore.dev>
In-Reply-To: <383683@nixpkgs.nixlore.dev>
References: <383683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383683#issuecomment-2772295420
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up: the `kando` package's FOD broke because of this: it has `cmake` in `nativeBuildInputs` and use `dontUseCmakeConfigure = true;` to disable the cmake hook, but because this PR only inherits `nativeBuildInputs`, the hook is not disabled.

I haven't seen any, but there might be other hooks that break the FOD.

Luckily we can specify `npmDeps` directly instead of using `npmDepsHash`, so this is circumventable.
