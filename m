From: "minec-aw" <minec-aw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Sat, 12 Jul 2025 00:12:35 +0000
Message-ID: <414394.c3064347722@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3064347722
X-GitHub-Login: minec-aw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed the error by modifying refind-install.py on line 250:
```py
for dest_path, source_path in config('additionalFiles'):
```
should be 
```py
for dest_path, source_path in config('additionalFiles').items():
```
to work.
