From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Fri, 07 Feb 2025 10:57:26 +0000
Message-ID: <358638.c2642590010@nixpkgs.nixlore.dev>
In-Reply-To: <358638@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#issuecomment-2642590010
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see pkgs/development/web/playwright/chromium-headless-shell.nix was added: is this mandatory for 1.50 to work ?

Playwright 1.49 introduced new browser chromium_shell that used by default for chromium headless mode https://github.com/microsoft/playwright/issues/33566.
So without it `--browser=chromium` won't work because newest version of chromium do not have headless shell that is used by `--browser=chromium` 

>  It seemed a bit controversial #216085 ?

In that PR they try to build headless shell just like chromium built from source in nixpkgs. In this pr I just download zip archive the same way we already do for firefox and webkit.
