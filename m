From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code 1.92.2 doesn't start in nix-shell
Date: Fri, 09 May 2025 08:47:04 +0000
Message-ID: <340553.c2865702144@nixpkgs.nixlore.dev>
In-Reply-To: <340553@nixpkgs.nixlore.dev>
References: <340553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340553#issuecomment-2865702144
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring AppArmor solved it for me. Create `/etc/apparmor.d/nix-vscode` with the following content:
```
abi <abi/4.0>,

include <tunables/global>

profile nix-vscode /nix/store/*-vscode-*/**/* flags=(default_allow) {
  userns,
}
```
You might need to reload AppArmor to make it work:
```
sudo systemctl reload apparmor
```
