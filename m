From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix linkOpenSSL=false by linking libxcrypt
Date: Sun, 28 Apr 2024 13:56:35 +0000
Message-ID: <307464.c2081492426@nixpkgs.nixlore.dev>
In-Reply-To: <307464@nixpkgs.nixlore.dev>
References: <307464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307464#issuecomment-2081492426
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In hindsight I'm skeptical of introducing `opensshMinimal`, since:
* it would have few users, and those users are free/able to define their own openssh package
* offering a package introduce maintenance/compatibility burden. We can always add `opensshMinimal` if there's more demand. *When in doubt, leave it out.*

I'll remove this package from the PR, but keep the test, covering `linkOpenssl=false` behavior.
