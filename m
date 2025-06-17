From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 07:48:44 +0000
Message-ID: <414495.c2979306731@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2979306731
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the issue is that the Elm package server doesn’t support Extended Main Secret and it’s agreed that this is not a meaningful security issue (it seems like lack of EMS breaks the security of session resumption, which the package server advertises support for, but it may be that Elm does not use it on the client end, or it can be disabled), then it seems like using the latest version of `tls` but explicitly disabling the EMS requirement (at the call site if possible, otherwise via patch) would be preferable to the security risk of using a downgraded package that is vulnerable to downgrade attacks with insecure versions of TLS.

Of course ideally the server would be fixed instead.
