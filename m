From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: init at 0.4.0
Date: Sun, 05 Nov 2023 23:40:30 +0000
Message-ID: <263320.c1793884283@nixpkgs.nixlore.dev>
In-Reply-To: <263320@nixpkgs.nixlore.dev>
References: <263320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263320#issuecomment-1793884283
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for the package: I was able to test it successfully with https://github.com/huggingface/llm.nvim. Seems like it breaks on darwin so maybe make it available only for linux ? Also the file could be moved to pkgs/by-name as recommended at https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme

initially, i set it like this
```nix
platforms = with platforms; [ linux ];
```
then, per recommendation from the [docs](https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms), i changed it to:
```nix
platforms = with platforms; [ all ];
badPlatforms = with platforms; [ darwin ];
```
however, i'm having trouble making nix build with either one because this is what nix detects as my platform:
`hostPlatform.config = "x86_64-unknown-linux-gnu"`
which isn't part of the list of [targets](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix)

What am I missing here?
