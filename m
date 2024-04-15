From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cornelis: init at 2024-04-08
Date: Mon, 15 Apr 2024 23:15:55 +0000
Message-ID: <304335.c2057966299@nixpkgs.nixlore.dev>
In-Reply-To: <304335@nixpkgs.nixlore.dev>
References: <304335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304335#issuecomment-2057966299
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to add `cornelis` to `nixpkgs` probably also worth adding the Vim plugin. Something like the following should do it in `pkgs/applications/editors/vim/plugins/overrides.nix`:
```nix
{ lib
[...]
, cornelis
[...]
,
}: self: super:
{
  [...]
  cornelis = buildVimPlugin {
    inherit (cornelis) pname version src;
    dependencies = with super; [ nvim-hs-vim vim-textobj-user ];
  };
  [...]
}
```
