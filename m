From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak cannot find system fonts
Date: Sun, 19 Apr 2026 16:56:10 +0000
Message-ID: <345517.c4276379367@nixpkgs.nixlore.dev>
In-Reply-To: <345517@nixpkgs.nixlore.dev>
References: <345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345517#issuecomment-4276379367
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I extended the script a little, mostly because my `~/.var/app/` contains data for flatpaks that are no longer installed:
```bash
#!/usr/bin/env bash

set -e
set -u
set -o pipefail

for app_id in $(ls ~/.var/app/) ; do
  if flatpak info "${app_id}" >& /dev/null ; then
    echo "=== ${app_id} ==="
    flatpak run --command=fc-cache "${app_id}" -f -v
  fi
done
```

Running this runs `fc-cache` for `com.heroicgameslauncher.hgl`, but the problem persists.
