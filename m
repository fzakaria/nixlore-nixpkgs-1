From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.system-fileio
Date: Wed, 07 May 2025 19:48:08 +0000
Message-ID: <404867.c2860046373@nixpkgs.nixlore.dev>
In-Reply-To: <404867@nixpkgs.nixlore.dev>
References: <404867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404867#issuecomment-2860046373
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we instead skip the tests? It is used by a bunch of packages in haskell and leads to build error of `datalad` and more imprtantly `git-annex` in darwin (due to `persistent-sqlite`):
```
------ system-fileio-0.3.16.6 failed with exit code 1 after 18s in checkPhase
----- persistent-sqlite-2.13.3.0
---- yesod-persistent-1.6.0.8
--- yesod-form-1.7.9
-- yesod-test-1.6.16
- yesod-static-1.6.1.0
git-annex-10.20250320
```
