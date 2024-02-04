From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.12.1 -> 0.13.1
Date: Sun, 04 Feb 2024 13:29:39 +0000
Message-ID: <286287.c1925750459@nixpkgs.nixlore.dev>
In-Reply-To: <286287@nixpkgs.nixlore.dev>
References: <286287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286287#issuecomment-1925750459
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just deployed this on my local NAS and upgraded from 0.12.1 to 0.13.1
App appears to be working without problems, database migration went through without problems and all all recordings/clips are still there. But the log was getting flooded with 
```
Feb 04 13:24:03 bart python3.11[2314048]: [2024-02-04 13:24:03] frigate.record.maintainer      ERROR   : Error occurred when attempting to maintain recording cache
Feb 04 13:24:03 bart python3.11[2314048]: [2024-02-04 13:24:03] frigate.record.maintainer      ERROR   : not enough values to unpack (expected 2, got 1)
```

I found [this issue](https://github.com/blakeblackshear/frigate/issues/8702#issuecomment-1820935674) and after clearing /var/cache/frigate together with a restart, the errors are gone. So if they expect the folder to be empty after every restart (and therefore also after an upgrade) we maybe should also clear this on start? Not sure if systemd has some fancy features for this to get a clean folder on every start or if I should just add a "rm -rf /var/cache/frigate/*" as a `PreStart=` into the unit?
