From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sqlite-lua: fix postPatch
Date: Tue, 22 Oct 2024 13:32:14 +0000
Message-ID: <350354.c2429300599@nixpkgs.nixlore.dev>
In-Reply-To: <350354@nixpkgs.nixlore.dev>
References: <350354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350354#issuecomment-2429300599
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the --replace needs updating
```
Running phase: patchPhase
substituteStream() in derivation vimplugin-sqlite.lua-2024-04-21: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'lua/sqlite/defs.lua')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
```
and also I tried to build by keeping only the nvimRequireCheck and it succeeded even though the previous part is wrong so it seems just requiring the module doesn't execute the critical path. The tests seem to do too much that would fail. I've had a look at  https://github.com/danielfalk/smart-open.nvim, looks like we would need at least a `sqlite:open()` call
