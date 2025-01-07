From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: shellcheck when cross-compiling x86_64 -> aarch64
Date: Tue, 07 Jan 2025 11:53:27 +0000
Message-ID: <370078.c2575098106@nixpkgs.nixlore.dev>
In-Reply-To: <370078@nixpkgs.nixlore.dev>
References: <370078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370078#issuecomment-2575098106
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that repro is a wrong, we definitely don't need `pkgsCross.aarch64-multiplatform.shellcheck` for cross build, buildPlatform's one should be used in writeShellScript etc.

I pretty sure, that following code need to be fixed
```
          shellcheckCommand = lib.optionalString shellcheckSupported ''
            # use shellcheck which does not include docs
            # pandoc takes long to build and documentation isn't needed for just running the cli
            ${lib.getExe shellcheck-minimal} ${lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)} "$target"
          '';
```
to use some like ` ${lib.getExe buildPackages.shellcheck-minimal}`
