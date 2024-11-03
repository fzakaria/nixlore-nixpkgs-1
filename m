From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding some new vim plugins
Date: Sun, 03 Nov 2024 15:42:12 +0000
Message-ID: <353253.c2453471267@nixpkgs.nixlore.dev>
In-Reply-To: <353253@nixpkgs.nixlore.dev>
References: <353253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353253#issuecomment-2453471267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plugin works fine for me on NixOs

Have you been using any specific config ?
If I understand the logic correctly, either the user has set a path for the dependencies ([here](https://github.com/chomosuke/typst-preview.nvim/blob/06778d1b3d4d29c34f1faf80947b586f403689ba/lua/typst-preview/config.lua#L7-L10)) or they are being looked for in `~/.local/share/nvim/typst-preview/` and eventually downloaded.
I would advise to add the following on `pkgs/applications/editors/vim/plugins/overrides.nix`:
```nix
typst-preview-nvim = super.typst-preview-nvim.overrideAttrs {
  postPatch = ''
    substituteInPlace lua/typst-preview/config.lua \
     --replace-fail "['tinymist'] = nil," "tinymist = '${lib.getExe tinymist}'," \
     --replace-fail "['websocat'] = nil," "websocat = '${lib.getExe websocat}',"
  '';

  nvimRequireCheck = "typst-preview";
};
```
