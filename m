From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite: add updateScript, burpsuite: 2025.4.2 -> 2025.5.1
Date: Fri, 30 May 2025 14:38:40 +0000
Message-ID: <412127.c2922579817@nixpkgs.nixlore.dev>
In-Reply-To: <412127@nixpkgs.nixlore.dev>
References: <412127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412127#issuecomment-2922579817
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iv'e set the script directory 
```bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
...
sed ... $SCRIPT_DIR/package.nix
```

And I think it's now fixed

```text
 nix-shell maintainers/scripts/update.nix --argstr path burpsuite

Going to be running update for following packages:
 - burpsuite-2025.5.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - burpsuite-2025.5.1: UPDATING ...
 - burpsuite-2025.5.1: DONE.

Packages updated!
```
