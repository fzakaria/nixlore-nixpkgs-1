From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Sat, 04 Jan 2025 13:21:20 +0000
Message-ID: <370432.c2571286825@nixpkgs.nixlore.dev>
In-Reply-To: <370432@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#issuecomment-2571286825
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One property I'd like for this PR to achieve is for `src.passthru` to be the same for both `forceFetchGit=false;` and `forceFetchGit=true;`

We could do that, though I'm not 100% it's for the best. `passthru` is only used here to expose variables through `drv.*` and not through `drv.passthru.*`.

---

What's interesting too is the fact that we *could* use `.overrideAttrs { rev = "new-rev"; }` on `fetchgit`-based stuff and it would work, since `rev` is only used as a bash variable.
However, if we also passed `passthru.rev` it would still allow the above behaviour, but when getting `.rev` of the derivation, it would get the `passthru.rev` value, which is still the old value.

(I'm not sure if you'd ever want to `.overrideAttrs` the rev value since there's a better `.override` interface, but still good to keep in mind)
