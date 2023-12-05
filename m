From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redoc-cli: crashes with MODULE_NOT_FOUND
Date: Tue, 05 Dec 2023 16:27:29 +0000
Message-ID: <272217.c1841145274@nixpkgs.nixlore.dev>
In-Reply-To: <272217@nixpkgs.nixlore.dev>
References: <272217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272217#issuecomment-1841145274
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the derivation completely skips the build phase `dontNpmBuild = true;`

That's because https://github.com/Redocly/redoc/blob/redoc-cli/cli/package.json doesn't have any `scripts`.

I guess that `tsc` should be run in the `buildPhase`. Feel free to make that change in a PR. I don't think anyone else is currently maintaining the package.
