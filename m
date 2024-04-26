From: "allsey87" <allsey87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Fri, 26 Apr 2024 12:16:06 +0000
Message-ID: <306953.c2079272586@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2079272586
X-GitHub-Login: allsey87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting enough, this does seem to work (on `master` and `23.11`):
```nix
pkgs = import sources.nixpkgs {
  config.replaceStdenv = {pkgs}: pkgs.addAttrsToDerivation {
    env.NIX_CFLAGS_COMPILE = "-O0";
  } pkgs.stdenv;
};
```
