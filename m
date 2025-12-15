From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Mon, 15 Dec 2025 18:00:02 +0000
Message-ID: <421750.c3656919778@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3656919778
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the dupe: this also affects the built-in package-version-server language server, which has to be installed separately or else you get errors in the language server settings even for projects that don't use package.json files.
> 
> I'm actually wondering though -- I did _not_ have any issues with the JSON LSP when I installed zed (just a few days ago). Is it possible that the original issue here is no longer an issue? I get autocomplete and property descriptions and all that jazz on my settings.json.

Currently, although openssl is already included by default in the fhs environment, package-version-server still reports a linking failure. Also, I don't know why my nix-config is triggering this LSP, there is no package.json in my directory.

Edit: I think I understand what's going on now. My nix-config needs json-language-server to serve settings.json, but zed comes with its own standalone json-language-server that's already archived. Now it's using nodejs installed, so a package.json might be generated, which would require package-version-server. Currently, I've added the following content to my home-manager configuration, and this warning no longer appears.

```
program.zed-editor.extraPackages = [
      pkgs.vscode-json-languageserver
];
```
If you encounter other extensions that require nodejs installation in the future, you can do the same. If there's really no separate package, you can add package-version-server as well, at least to avoid annoying warnings.

Edit: Well, my assumption might be wrong, and adding pkgs.vscode-json-languageserver will still trigger package-version-server.

Edit: I found the actual cause, my `flake.lock caused zed to start package-version-server.
