From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Wed, 04 Sep 2024 12:35:04 +0000
Message-ID: <261801.c2328872076@nixpkgs.nixlore.dev>
In-Reply-To: <261801@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801#issuecomment-2328872076
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I don't understand that last comment. Do you mean that not supporting nested python environments is a feature? Could you please explain the benefits of not being able to do this?

```nix
{python3, ...}: let
  py3 = python3.withPackages (ps: [ps.ansible])
in
  py3.withPackages (ps: [ps.werkzeug])
```
