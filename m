From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: revert enabling TLS verification when `NIX_SSL_CERT_FILE`
Date: Sat, 26 Oct 2024 12:34:44 +0000
Message-ID: <351420.c2439568339@nixpkgs.nixlore.dev>
In-Reply-To: <351420@nixpkgs.nixlore.dev>
References: <351420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351420#issuecomment-2439568339
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW (I didn’t see the initial PR), the use of `builtins.getEnv` here meant that it would break depending on whether or not you were using flakes, since accessing environment variables is forbidden in pure evaluation mode, and I believe that applies even if it’s getting passed through to the builders. Probably needs a slightly different approach when we do this again (which I support).
