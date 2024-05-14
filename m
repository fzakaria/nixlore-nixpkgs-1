From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recoll: recollindex: filters/rcljoplin.py broken
Date: Tue, 14 May 2024 13:33:05 +0000
Message-ID: <311619.c2110259725@nixpkgs.nixlore.dev>
In-Reply-To: <311619@nixpkgs.nixlore.dev>
References: <311619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311619#issuecomment-2110259725
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick response.

I found out that both the 23.11 and the 24.05 variant run fine if run like
`nix-shell -p python311 recoll --run recollindex`
and that both variants fail if started in a 24.05 environment via system path `/run/current-system/sw/bin/recollindex`. I have no python in my system path.

Also the error is not reproducible with `-i`.

Minimal reproducible setting:

```
mkdir /tmp/r /tmp/e
echo "topdirs = /tmp/e" > /tmp/r/recoll.conf
nix-shell --pure -p recoll --run "recollindex -c /tmp/r" # bad run
nix-shell --pure -p python311 recoll --run "recollindex -c /tmp/r" # good run
```

Honestly I do not even know what's the outcome of running or missing `share/recoll/filters/rcljoplin.py`
