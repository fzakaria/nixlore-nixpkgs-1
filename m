From: "asimpson" <asimpson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2-2.13.33 failing due to urllib3 2.0
Date: Wed, 14 Aug 2024 17:57:30 +0000
Message-ID: <267864.c2289482964@nixpkgs.nixlore.dev>
In-Reply-To: <267864@nixpkgs.nixlore.dev>
References: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864#issuecomment-2289482964
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this for the first time. I resolved it by adding this to my `shell.nix`:

```nix
  shellHook = ''
    export PYTHONPATH=""
  '';
```
