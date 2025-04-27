From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.17.7 -> 1.18.1
Date: Sun, 27 Apr 2025 13:18:48 +0000
Message-ID: <398248.c2833456083@nixpkgs.nixlore.dev>
In-Reply-To: <398248@nixpkgs.nixlore.dev>
References: <398248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398248#issuecomment-2833456083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression for darwin:

```
> bindfs.c:888:57: error: use of undeclared identifier 'DT_LNK'
       >   888 |         if ((settings.resolve_symlinks && de->d_type == DT_LNK) || readdirplus) {
       >       |                                                         ^
       > bindfs.c:892:60: error: use of undeclared identifier 'DT_LNK'
       >   892 |             if (settings.resolve_symlinks && de->d_type == DT_LNK) {
       >       |                                                            ^
       > 2 errors generated.
```
