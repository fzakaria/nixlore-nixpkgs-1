From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Thu, 12 Jun 2025 06:09:00 +0000
Message-ID: <392426.rc2141790316@nixpkgs.nixlore.dev>
In-Reply-To: <392426.rc2139278468@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev> <392426.rc2139278468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#discussion_r2141790316
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qr-backup/package.nix b/pkgs/by-name/qr/qr-backup/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    substituteInPlace tests/test.py \
> +      --replace-fail '"python3", "qr-backup"' "'$out/bin/qr-backup'"
> +    export GNUPGHOME="$(mktemp -d)"
> +    make test-fast
> +    runHook postInstallCheck
> +  '';

> That's python2

Oops

---

I did look into this a little more; the docs seemingly imply `checkPhase` is preferred,

https://github.com/NixOS/nixpkgs/blob/ff07dec4ca7751cb8ffb0483684d67f526fbcea2/doc/languages-frameworks/python.section.md?plain=1#L1244-L1251

However, using `checkPhase` causes `versionCheckHook` to not run. I also tried adding `versionCheckHook` to both `nativeCheckInputs` and `nativeInstallCheckInputs`, but no change.
