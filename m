From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: environmentFile is not effective for uWSGI vassal
Date: Fri, 01 Mar 2024 21:08:13 +0000
Message-ID: <292652.c1973920541@nixpkgs.nixlore.dev>
In-Reply-To: <292652@nixpkgs.nixlore.dev>
References: <292652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292652#issuecomment-1973920541
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added this to my personal config:
```Nix
services.uwsgi.instance.vassals.searx.env = lib.strings.splitString "\n" (lib.readFile ./searxng.env);
```
and it does work.
