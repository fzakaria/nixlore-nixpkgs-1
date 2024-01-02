From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PHP 8.3 with php-acpu
Date: Tue, 02 Jan 2024 11:03:28 +0000
Message-ID: <278243.c1873885131@nixpkgs.nixlore.dev>
In-Reply-To: <278243@nixpkgs.nixlore.dev>
References: <278243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278243#issuecomment-1873885131
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm not able to reproduce the issue, therefore could you run this command on your machine?
```
nix build --impure --expr "(import <nixpkgs> {}).php83.buildEnv { extensions = ({ enabled, all }: (enabled ++ (with all; [apcu bcmath gmp imagick opcache pdo pdo_pgsql redis]))); extraConfig = ''apcu.enable_cli=1''; }" --show-trace
```
Thanks!
