From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.gettext
Date: Tue, 15 Oct 2024 04:25:56 +0000
Message-ID: <348658.c2412868727@nixpkgs.nixlore.dev>
In-Reply-To: <348658@nixpkgs.nixlore.dev>
References: <348658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348658#issuecomment-2412868727
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a dumb fix:
```
substituteInPlace gettext-runtime/intl/dcigettext.c --replace-fail "char *getcwd ();" ""
```
