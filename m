From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Tue, 15 Oct 2024 21:57:28 +0000
Message-ID: <348105.c2415236680@nixpkgs.nixlore.dev>
In-Reply-To: <348105@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#issuecomment-2415236680
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @gepbird, finally got it to build. Now, how can I test this? After building I do have that result simlink, but I don't know how to test this. If it matters, I'm using nixvim for defining my nvim config.

I'm glad to hear you got it to build!

To test it you can create a folder for example called `blink-cmp-test` and cd into it. Then create a `flake.nix` file and put this config into it:
```nix
{
  inputs = {
    nixpkgs-blink-cmp.url = "github:Balssh/nixpkgs/add-vim-blink";
    nixvim.url = "github:nix-community/nixvim";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = inputs: with inputs;
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs-blink-cmp = import nixpkgs-blink-cmp { inherit system; };
        nixvimModule = {
          module = {
            extraPlugins = [
              pkgs-blink-cmp.vimPlugins.blink-cmp
            ];
            extraConfigLua = ''
              require 'blink-cmp'.setup {
              }
            '';
          };
        };
      in
      {
        packages.default = nixvim.legacyPackages.${system}.makeNixvimWithModule nixvimModule;
      });
}
```

Next run `git init && git add .` (no need to commit it or upload anywhere, just flakes ignore files that are untracked by git).
And finally run `nix run`, you should see Neovim open up with the plugin loaded from your PR. Right now it throws an error, I'll let you figure it out:
```
Error while downloading blink.cmp pre-built binary: Can't download from github due to not being on a git tag and no fuzzy.prebuiltBinaries.forceVersion set, but found no built version of the library. Either r
  un `cargo build --release` via your package manager, switch to a git tag, or set `fuzzy.prebuiltBinaries.forceVersion` in config. See the README for more info.
```

For testing the plugin fully locally, in the `flake.nix` file you can replace this line:
```nix
    nixpkgs-blink-cmp.url = "github:Balssh/nixpkgs/add-vim-blink";
```
with
```nix
    nixpkgs-blink-cmp.url = "/home/myuser/path/to/my/nixpkgs";
```
And test it with `nix flake lock --update-input nixpkgs-blink-cmp && nix run` (flakes have some quirks, like caching a local input, that's why it's recommended to update it every time you test it).
