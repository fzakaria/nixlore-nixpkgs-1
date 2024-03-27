From: "contini-aron" <contini-aron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.6.4.1
Date: Wed, 27 Mar 2024 11:59:01 +0000
Message-ID: <290598.c2022596214@nixpkgs.nixlore.dev>
In-Reply-To: <290598@nixpkgs.nixlore.dev>
References: <290598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290598#issuecomment-2022596214
X-GitHub-Login: contini-aron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PowerUser64 i was trying to build from source in the meantime this PR is reviewed and got an hash error mismatch

### steps to reproduce
```bash
 nix build github:PowerUser64/nixpkgs/zrythm-6.3-b#zrythm
```
### error

```bash
error: hash mismatch in fixed-output derivation '/nix/store/hckfhayyh20p35qhb772dmgsb854bwqz-source.drv':
         specified: sha256-OjUZzU5mqsM+8HkUvSD7E3WPiO+X9uzDwQA4rheJXTg=
            got:    sha256-veRzcxLGP8jkm0qWK98aSfEMv/UFPkgPOT/yRI8jfdc=
```
the specified hash seems to be the one for gitlab zrythm in this code block
```nix
  src = fetchFromGitLab {
    domain = "gitlab.zrythm.org";
    owner = "zrythm";
    repo = "zrythm";
    rev = "v${finalAttrs.version}";
    hash = "sha256-OjUZzU5mqsM+8HkUvSD7E3WPiO+X9uzDwQA4rheJXTg=";
  };
```

hope this helps
