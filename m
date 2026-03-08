From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Sun, 08 Mar 2026 16:08:18 +0000
Message-ID: <363068.c4019369368@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-4019369368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the following as part of /etc/profile
```
# dedupe XDG_DATA_DIRS
DEDUPE_XDG_DATA_DIRS="$(awk -v RS=: '{ if (!arr[$0]++) { printf("%s%s", !ln++ ? "" : ":", $0) }}' <<<"$XDG_DATA_DIRS")"
export XDG_DATA_DIRS=$DEDUPE_XDG_DATA_DIRS
unset DEDUPE_XDG_DATA_DIRS
```
