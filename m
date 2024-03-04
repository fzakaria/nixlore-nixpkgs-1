From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Mon, 04 Mar 2024 09:56:15 +0000
Message-ID: <288052.c1976182256@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-1976182256
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That and the fact that we haven't been building CET-enabled packages so far

OK, that was part of what confused me, sorry!
I misread in https://gcc.gnu.org/install/configure.html that `--enable-cet=auto` being the default implies CET being enabled on our end. After rebuilding `pkgs.hello` with `-fcf-protection` and comparing the results with `diffoscope` I realized that this is clearly not the case.

My confusion came from the wrong assumption that part of this was already in place and thus at least people with 6.6 should've noticed issues already if any. Given that this is not the case, I agree with your assessment :+1:
