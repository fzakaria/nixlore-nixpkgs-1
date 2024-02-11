From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint: init at 16.2.0
Date: Sun, 11 Feb 2024 23:19:34 +0000
Message-ID: <285348.c1937908777@nixpkgs.nixlore.dev>
In-Reply-To: <285348@nixpkgs.nixlore.dev>
References: <285348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285348#issuecomment-1937908777
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current stylelint package only works for css files and fails for other dialects such as scss:
```
$ stylelint my-project/src/main.scss
Error: Cannot resolve custom syntax module "postcss-scss". Check that module "postcss-scss" is available and spelled correctly.

Caused by: Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'postcss-scss' imported from /nix/store/wlnjf25g7w85z29q3x04ln304yp70yrz-stylelint-16.2.0/lib/node_modules
/stylelint/lib/utils/dynamicImport.mjs
```

This is because stylint marked dependencies like postcss-scss [dev dependencies](https://github.com/stylelint/stylelint/blob/16.2.0/package.json#L239) and buildNpmPackage doesn't install dev dependencies (at least by default, maybe there's a flag?).

Applying a [patch](https://github.com/stylelint/stylelint/commit/ab4d0a42df2bdc6a95675cd341f8c511543420d9.patch) that changes this dev-dependency to a normal dependency fixes the issue. Patching package.json and package-lock.json feels dirty and there must be a better way to do it with nix, this is just a quick solution I found.

I think we should add support for these css dialects either by adding it to the main stylelint package or making another package like stylelintFull.

I understand if this issue is out of the scope of this PR, just wanted to mention here if you are working on it anyway.
