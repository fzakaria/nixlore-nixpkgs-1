From: "karb94" <karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Sat, 30 Nov 2024 19:41:49 +0000
Message-ID: <344300.c2509168841@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-2509168841
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just completed my migration and I would like to share my experience following this guide.

1. The second sed command needs the `-E` flag to allow the use of parenthesis without escaping them
2. The second sed command did not replace multiple instances of 'upload/' in the same line. This is because it matches eagerly until the next forward slash (`(.*)/`) which in the case of multiple 'upload/' paths will match until the last one so the '`/g`' flag is useless. Instead, preventing the pattern from matching the tab character (used to separate the different fields) produced the desired result
```bash
sed -E "s#upload/([^\t]+)/#$TARGET_LOCATION/\1/#g" ./immich-fixed-search-path.sql > ./immich-final.sql
```
3. I don't understand why this guide assumes that your postgres database username (`DB_USERNAME`) is 'immich' in the docker image. [The default value upstream is 'postgres'](https://immich.app/docs/install/environment-variables/) so this guide won't work for 90% of the people (including myself and @mhdask). The sed command provided by @mhdask to fix database username issue wasn't converting all instances of 'postgres' into 'immich' so I ended up just using `sed 's/postgres/immich/g'` which seems to work fine.
