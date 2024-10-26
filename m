From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: revert enabling TLS verification when `NIX_SSL_CERT_FILE`
Date: Sat, 26 Oct 2024 14:45:36 +0000
Message-ID: <351420.c2439606914@nixpkgs.nixlore.dev>
In-Reply-To: <351420@nixpkgs.nixlore.dev>
References: <351420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351420#issuecomment-2439606914
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW (I didn’t see the initial PR), the use of `builtins.getEnv` here meant that it would break depending on whether or not you were using flakes, since accessing environment variables is forbidden in pure evaluation mode, and I believe that applies even if it’s getting passed through to the builders. Probably needs a slightly different approach when we do this again (which I support).

Yup but I wanted to limit the chances of breaking something and start by supporting `NIX_SSL_CERT_FILE` like it is the case in some other fetchers. It is still an improvement on some situations (and `NIX_SSL_CERT_FILE` is in `impureEnvVars`) and it allows us to start identifying some issues.

Anyway the `curl: (77) error setting certificate file` error is surprising to me when it is set to the cacert CA bundle path, I will reproduce so I can troubleshot it.
