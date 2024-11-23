From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autoconfigure' setting
Date: Sat, 23 Nov 2024 18:33:39 +0000
Message-ID: <356271.c2495602237@nixpkgs.nixlore.dev>
In-Reply-To: <356271@nixpkgs.nixlore.dev>
References: <356271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356271#issuecomment-2495602237
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabled by default to let users test first for instance with `neovim.overrideAttrs({ autoconfigure = true;})`. 
The only concern I have is with the naming. I would like us to address the autoaddition of plugin runtimeDeps in the neovim wrapper see https://github.com/NixOS/nixpkgs/issues/352738. This will start disabled by default as well. Is this going to be a different flag or the same for simplicity ?
Maybe something like that ?
```
wrapper = {
autoconfigure ? false
autoconfigureRuntimeDeps ? autoconfigure
...
}:
...
```
