From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] code-cursor: with-extensions
Date: Sat, 12 Jul 2025 12:46:57 +0000
Message-ID: <424272.c3065284605@nixpkgs.nixlore.dev>
In-Reply-To: <424272@nixpkgs.nixlore.dev>
References: <424272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424272#issuecomment-3065284605
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhh, I don't understand the difference between:
> 
> ```nix
> code-cursor-with-extensions.override {
>   vscodeExtensions = with vscode-extensions; [ bbenoist.nix ];
> }
> ```
> 
> and
> 
> ```nix
> vscode-with-extensions.override {
>   vscode = code-cursor;
>   vscodeExtensions = with vscode-extensions; [ bbenoist.nix ];
> }
> ```
> 
> They do the same thing to me, and I tested them both and they seem to work equally well. When I run `difft pkgs/applications/editors/vscode/with-extensions.nix pkgs/by-name/co/code-cursor/with-extensions.nix` I mostly see `s/vscode/code-cursor/`, further establishing that this is basically the same file twice.
> 
> Thanks for implementing this idea, but I think duplicating code isn't really necessary to achieve this.
> 
> To be fair to reduce confusion with this it might be helpful to have a `code-cursor-with-extensions = vscode-with-extensions.override { vscode = code-cursor; };` alias, so it is clear that such a wrapper can also be used for cursor.

Ok I've implemented it like that and it works fine :)
