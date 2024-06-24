From: "RobFisher" <RobFisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix build, move to by-name
Date: Mon, 24 Jun 2024 17:19:38 +0000
Message-ID: <321236.c2187051132@nixpkgs.nixlore.dev>
In-Reply-To: <321236@nixpkgs.nixlore.dev>
References: <321236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321236#issuecomment-2187051132
X-GitHub-Login: RobFisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate the work you're doing, @superherointj . Could this explain also https://github.com/logseq/logseq/issues/10851 :
```
Error: The module '/nix/store/qiv0cgr5l5cl5j8x0wxl267519b2zw3v-logseq-0.10.9/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 118. This version of Node.js requires
NODE_MODULE_VERSION 119. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
```
?

btw, in case anyone is wondering, to allow Electron 28:
```nix
  nixpkgs.config.permittedInsecurePackages = [
    "electron-28.3.3"
  ];
```
