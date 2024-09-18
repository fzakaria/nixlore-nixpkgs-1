From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunatask: add update script
Date: Wed, 18 Sep 2024 22:11:42 +0000
Message-ID: <342842.c2359493679@nixpkgs.nixlore.dev>
In-Reply-To: <342842@nixpkgs.nixlore.dev>
References: <342842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342842#issuecomment-2359493679
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using a python script just to parse a xml feed seems a bit overkill to me but if it works well

I found out why my first try with xmllint didn't work:
The feed xml uses namespaces, seemingly a known problem with xmllint: https://stackoverflow.com/a/75540336.

Got it working but maybe the python version is easier to maintain?

```shell
#!/usr/bin/env nix-shell
#!nix-shell -i bash --packages common-updater-scripts curl libxml2

set -euo pipefail

URL="https://lunatask.app/releases/atom.xml"

FIRST_TITLE="$(curl -s "$URL" | xmllint --nonet --nocdata --xpath '//*[local-name() = "entry"][1]/*[local-name() = "title"]/text()' -)"

VERSION="${FIRST_TITLE/Lunatask v/}"

exec update-source-version lunatask "$VERSION"
``` 

Let me know if I should push the bash version :)
