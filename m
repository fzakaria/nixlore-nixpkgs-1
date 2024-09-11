From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `pkgs/top-level/impure.nix`
Date: Wed, 11 Sep 2024 21:11:54 +0000
Message-ID: <339635.c2344710872@nixpkgs.nixlore.dev>
In-Reply-To: <339635@nixpkgs.nixlore.dev>
References: <339635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339635#issuecomment-2344710872
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to believe that no one is putting anything in environment variables and user directories to manipulate the outcome of Nix evaluations any more.

Fwiw it's kinda useful for development purposes though:

I regularly do `NIXPKGS_ALLOW_UNFREE=1 nix-build ...` when testing PRs with unfree packages being changed.

Also, I have `$NIXPKGS_CONFIG` set for the following config:

```nix
{
  allowAliases = false;
  checkMeta = true;
}
```

Sole use-case is also nixpkgs maintenance.
