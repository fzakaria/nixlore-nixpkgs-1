From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 20 Nov 2024 23:33:12 +0000
Message-ID: <352277.c2489752905@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2489752905
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though there are no build failures, there are many false positives (script still exits with "everything was ok" if only one of the options succeed), see for example `vimPlugins.cheatsheet-nvim`:

```
======================================================
Require check succeeded for the following modules:
  - cheatsheet.utils
All lua modules were checked.

Require check failed for the following modules:
  - cheatsheet
  - cheatsheet.config
  - cheatsheet.telescope.actions
  - cheatsheet.telescope.init
  - telescope._extensions.cheatsheet
======================================================
```
