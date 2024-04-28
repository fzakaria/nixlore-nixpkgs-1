From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix linkOpenSSL=false by linking libxcrypt
Date: Sun, 28 Apr 2024 14:04:48 +0000
Message-ID: <307464.c2081494891@nixpkgs.nixlore.dev>
In-Reply-To: <307464@nixpkgs.nixlore.dev>
References: <307464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307464#issuecomment-2081494891
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I'm skeptical of the value of `withZlib` too. I had added that parameter so it could be set to `false` for `opensshMinimal` (so it was minimal), but since I'm not going to add `opensshMinimal`, there's less of a need for `withZlib`. zlib functionality likely occurs post-auth so doesn't have as large an attack surface as, say, OpenSSL/PAM.

I'll remove the zlib parameter too.
