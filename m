From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Sun, 19 Jul 2026 13:41:08 +0000
Message-ID: <367739.c5015937259@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-5015937259
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ways to address this essentially boils down to either

* Ban inheriting from `src` in `meta`
* Lean on lazy eval and let `meta.changelog` and co fail to eval for downstream overrides _(current status quo)_
* Put fallback logic or more semantic `meta` alternatives into `fetchFromGithub` and co
* Put fallback logic into the `meta` of every derivation

We could make a rigid rule regarding this, or soft guidelines ranking the options by preference
