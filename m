From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure of ldc-built programs is too large
Date: Sun, 30 Mar 2025 21:46:17 +0000
Message-ID: <324306.c2764759999@nixpkgs.nixlore.dev>
In-Reply-To: <324306@nixpkgs.nixlore.dev>
References: <324306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324306#issuecomment-2764759999
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that https://github.com/NixOS/nixpkgs/pull/324400 was merged which took care of most of the issue.

@CyberShadow are there any more cases where `ldc` is bloating the closure size?

---

Also: should we actually patch the compiler so that any `/nix/store` prefixes embedded into the file via `assert` or `__FILE__` get replaced with something else?
like with `--remap-path-prefix` in `rustc`, see https://github.com/ldc-developers/ldc/issues/3908
