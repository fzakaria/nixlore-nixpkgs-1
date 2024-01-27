From: "ogoid" <ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.549
Date: Sat, 27 Jan 2024 18:26:49 +0000
Message-ID: <284287.c1913284445@nixpkgs.nixlore.dev>
In-Reply-To: <284287@nixpkgs.nixlore.dev>
References: <284287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284287#issuecomment-1913284445
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I only saw #243341 and not this other pull you mentioned.

I agree that we should favor #263108.

The addition of `.split(" ")[0]` was due to a problem (which #243341 also had) when executing `quarto check`: `dart-sass --version` was outputting an extra suffix ("1.69.7 compiled with dart2js 3.24") not handled by `trim` alone. But now rechecking it I see that the current sass command is outputting just "1.70.0", and this addition is not necessary anymore.

The only improvement my version has is that the patch to `quarto.js` is not necessary: the bash script calls `$QUARTO_DENO` if existent.

I'm closing my request.
