From: "kesor" <kesor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Wed, 14 May 2025 18:28:34 +0000
Message-ID: <265128.c2881153786@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-2881153786
X-GitHub-Login: kesor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I ended up doing, is instead of installing `pkgs.qjackctl`, I installed this -

```
(writeShellScriptBin "qjackctl" ''exec ${pkgs.pipewire.jack}/bin/pw-jack ${pkgs.qjackctl}/bin/qjackctl'')
```
