From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Tue, 10 Dec 2024 18:06:56 +0000
Message-ID: <346016.c2532492659@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2532492659
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @atimofeev - did you get anywhere with this? I ran into this issue on another box and the only way I could sort it was by overriding the cache directory manually like so:

```
systemd.services.homepage-dashboard.environment.HOMEPAGE_CACHE_DIR = lib.mkForce "/tmp/homepage-dashboard";
```

Did you get the above config working?
