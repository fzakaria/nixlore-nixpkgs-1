From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bend
Date: Sat, 18 May 2024 00:04:17 +0000
Message-ID: <312527.c2118508913@nixpkgs.nixlore.dev>
In-Reply-To: <312527@nixpkgs.nixlore.dev>
References: <312527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312527#issuecomment-2118508913
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're alllmost there. For runtime deps, you should use `wrapProgram`. Replace the `buildInputs` line with:

```nix
  nativeBuildInputs = [ pkgs.makeWrapper ];
  postInstall = ''
    wrapProgram $out/bin/bend \
      --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.hvm ]}
  '';
```
