From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Tue, 05 Mar 2024 15:46:09 +0000
Message-ID: <291640.c1979073778@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-1979073778
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running this on MacOS but can't execute the resulting `Sonarr` executable, strangely:
```
❯ nix run 'github:tie/nixpkgs/sonarr-v4#sonarr'
zsh: killed     nix run 'github:tie/nixpkgs/sonarr-v4#sonarr'
```
or, more directly,
```
❯ /nix/store/m7ykc6igjqq9ivnb6rca0qlz8njr68fp-sonarr-4.0.1.929/bin/Sonarr
zsh: killed     /nix/store/m7ykc6igjqq9ivnb6rca0qlz8njr68fp-sonarr-4.0.1.929/bin/Sonarr
```
and there's a Console message saying
```
ASP: Security policy would not allow process: 65161, /nix/store/m7ykc6igjqq9ivnb6rca0qlz8njr68fp-sonarr-4.0.1.929/lib/sonarr/Sonarr
```
In contrast, this correctly starts the server:
```
❯ nix run 'github:NixOS/nixpkgs/nixpkgs-unstable#sonarr'
```
Perhaps there's a codesigning step missing for darwin, but I'mn not an expert on such things sorry.
