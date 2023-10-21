From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add some missing `runHook`s in `pkgs/tools`
Date: Sat, 21 Oct 2023 09:08:26 +0000
Message-ID: <262416.c1773726612@nixpkgs.nixlore.dev>
In-Reply-To: <262416@nixpkgs.nixlore.dev>
References: <262416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262416#issuecomment-1773726612
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target staging, also splitting this into multiple commits makes it easier to revert on a granular level. Something i cooked up, untested:
```shell
nix-env -f "." -I nixpkgs="." -qa --meta --json --show-trace --arg config "import ./pkgs/top-level/packages-config.nix" >packages.json

jq <packages.json 'to_entries[] | select(.value.meta.position) | "\(.key):\(.value.meta.position)"' | 
while IFS=: read attrpath fname line col; do 
    git diff "$fname" &>/dev/null || continue
    git add "${fname}"
    git commit -m "${attrpath}: did a thing"
done
```
