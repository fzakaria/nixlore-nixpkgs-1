From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: Add mdns lib depencency
Date: Wed, 07 May 2025 16:18:51 +0000
Message-ID: <404241.c2859209009@nixpkgs.nixlore.dev>
In-Reply-To: <404241@nixpkgs.nixlore.dev>
References: <404241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404241#issuecomment-2859209009
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems sensible to me. Do you see librespot announcing itself now?

@Mindavi yes, this fixed my setup

@paulmiro 

> This looks like a duplicate of #396637

You're right, this is a duplicate, I wasn't aware of this.

> Also, in my testing, both the build and the resulting binary work just fine without the `mdns` package. So I believe it isn't needed.

The binary does run, but I wasn't able to get discovery working with the default settings. 

My call: 
```
librespot -n 'Music Laptop'  \
  --device-type stb  \
  -b 320  \
  --backend pulseaudio  \
  --enable-volume-normalisation  \
  --zeroconf-port 15353
```

results in this error with the application stopping and discovery not working
```
[2025-05-04T17:33:50Z INFO  librespot] librespot 0.6.0 VERGEN_IDEMPOTENT_OUTPUT (Built on 1980-01-01, Build ID: 315532800, Profile: release)
[2025-05-04T17:33:50Z ERROR librespot] Credentials are required if discovery and oauth login are disabled.
```

This worked before upgrading from 24.05 (librespot `0.4.2` -> `0.6.0`)
