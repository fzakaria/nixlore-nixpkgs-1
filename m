From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: VimPlugins.venv-selector
Date: Fri, 21 Feb 2025 18:14:57 +0000
Message-ID: <378818.c2675236420@nixpkgs.nixlore.dev>
In-Reply-To: <378818@nixpkgs.nixlore.dev>
References: <378818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378818#issuecomment-2675236420
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [auto-generated build](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs)

```sh
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "linux-cultist/venv-selector.nvim"'
```

modified with the output of

```sh
nix-prefetch-git https://github.com/linux-cultist/venv-selector.nvim.git --rev e82594274bf7b54387f9a2abe65f74909ac66e97
```

to select the [HEAD rev of the correct ref `regexp`](https://github.com/linux-cultist/venv-selector.nvim/tree/regexp) based on the recommendation in [linux-cultist/venv-selector.nvim@6a1b15e](https://github.com/linux-cultist/venv-selector.nvim/commit/6a1b15eb35bbb827b6db428055087e2dbf32838f)

and tested revealing the need to add `nvimSkipModule = [ "venv-selector.cached_venv" ]` in particular for the `regexp` ref is

```nix
vimUtils.buildVimPlugin {
  pname = "venv-selector.nvim";
  version = "2024-09-15";
  src = fetchFromGitHub {
    owner = "linux-cultist";
    repo = "venv-selector.nvim";
    rev = "e82594274bf7b54387f9a2abe65f74909ac66e97";
    sha256 = "0d2lzx5b1jc0zq92ziy83apxak6b2rjsgi8nz6jwyy58l96lhb03";
  };
  meta.homepage = "https://github.com/linux-cultist/venv-selector.nvim/";
  nvimSkipModule = [
    "venv-selector.cached_venv"
  ];
}
```

If it is possible to pass a non-default ref to the `vimPluginsUpdater` script, this could be auto-generated with an `nvimSkipModule` overlay; otherwise, it may need to be included among the manually maintained plugins assuming @linux-cultist does not merge `regexp` to `main` https://github.com/linux-cultist/venv-selector.nvim/commit/6a1b15eb35bbb827b6db428055087e2dbf32838f#commitcomment-152853984 .
