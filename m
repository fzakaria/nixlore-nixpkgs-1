From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seclists: add archiveExtract option
Date: Sat, 21 Sep 2024 13:56:25 +0000
Message-ID: <329917.c2365196406@nixpkgs.nixlore.dev>
In-Reply-To: <329917@nixpkgs.nixlore.dev>
References: <329917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329917#issuecomment-2365196406
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @D3vil0p3r, sorry for keeping you waiting.
Here is what I was thinking about: https://github.com/D3vil0p3r/nixpkgs/pull/1 .

Then, one could use it as:
```bash
nix-shell -p 'seclists.override { archivesToExtract = [ "Passwords/Leaked-Databases/rockyou.txt.tar.gz" "Passwords/Leaked-Databases/rockyou-withcount.txt.tar.gz" ]; }'
```
for example. Or within a `.nix` expression.

Pro is that you can pick precisely what you want to extract or not (minimal package size in store). Con is that we don't have type validation.
