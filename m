From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Thu, 12 Jun 2025 06:23:06 +0000
Message-ID: <392426.c2965268768@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2965268768
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7aed00932f52 → d32e2637dc6e:
- add missing `{pre,post}Install` hooks
- change spacing around `{pre,post}InstallCheck` hooks for consistency
- don’t refer to `src.tag` in `meta.changelog`, as `src` may be overridden.

---

I’ve kept `installCheckPhase` for now. Let me know if this needs to be changed to `checkPhase`. Currently, `versionCheckHook` stops functioning if `checkPhase` is set, since `buildPythonApplication` overwrites the default `installCheckPhase` with the contents of `checkPhase` here:

https://github.com/NixOS/nixpkgs/blob/9eff0bb895538ed74c5efd742ba836d7950b1ea3/pkgs/development/interpreters/python/mk-python-derivation.nix#L387-L391

This presumably wipes out the default `preInstallCheck` hook, so that would need to be worked around by either running `preInstallCheck` in `checkPhase` (actually `installCheckPhase` anyways) or running `versionCheckHook` directly.
