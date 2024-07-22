From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 03:26:47 +0000
Message-ID: <329008.c2241971112@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2241971112
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you do not have `NIX_PATH` env.  You can set that like this:

```bash
export NIX_PATH=nixpkgs=/path/to/your/nixpkgs
./update-elpa
```

or

```bash
# flake:nixpkgs means nixpkgs in your flake registry
export NIX_PATH=nixpkgs=flake:nixpkgs
./update-elpa
```
