From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 27 Feb 2025 21:00:24 +0000
Message-ID: <287923.c2689101179@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2689101179
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking good, I'll give this a go on one of my machines. Regarding the declarative config I'd be worried about:
> 
> ```
> [Meta]
> MigrationVersion=8
> ```
> 
> It might be best to implement the config merging strategy already?

Great! Please report back if you experience any issues.

What makes you worry about that part of the config specifically? gendeepINI should be able to handle that setting fine, based on a quick check in nix repl:

```
nix-repl> gendeepINI {Meta.MigrationVersion = 8;}
"[Meta]\nMigrationVersion=8\n"
```

Merging would be great, But like mentioned previously it would take some time to implement it in a nice way. Blocking this PR for that is not worth it atm. I'd prefer to get a "good enough" module out first and refine it in the next PR.
