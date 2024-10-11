From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` fails for paths located in `/nix/store` on sandboxed Darwin
Date: Fri, 11 Oct 2024 21:55:46 +0000
Message-ID: <343576.c2408168954@nixpkgs.nixlore.dev>
In-Reply-To: <343576@nixpkgs.nixlore.dev>
References: <343576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343576#issuecomment-2408168954
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`update-python-libraries` uses the same pattern which fails in the sandbox: https://github.com/NixOS/nixpkgs/blob/b4071a961b6cce17d50a1b3ae7ceca0d8b3e88e5/pkgs/development/interpreters/python/update-python-libraries/default.nix#L11-L12

```
patching script interpreter paths in /nix/store/9m8896qp3q48vx0d2ggflxa1jp0zj50w-update-python-libraries
/nix/store/9m8896qp3q48vx0d2ggflxa1jp0zj50w-update-python-libraries: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5n69zg6yrzsdfq7rnwf917fnwr32ggf9-python3-3.12.5-env/bin/python3"
sed: couldn't open temporary file /nix/store/sed22FWjT: Operation not permitted
```
