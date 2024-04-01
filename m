From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jishaku: patch hardcoded /bin/bash default to /bin/sh
Date: Mon, 01 Apr 2024 03:02:25 +0000
Message-ID: <298617.c2029076590@nixpkgs.nixlore.dev>
In-Reply-To: <298617@nixpkgs.nixlore.dev>
References: <298617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298617#issuecomment-2029076590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't the replacement be nix bash?
```nix
  postPatch = ''
    substituteInPlace jishaku/shell.py \
      --replace-fail '"/bin/bash"' '"${lib.getBin bash}/bin/bash"'
  '';
```
