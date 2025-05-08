From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: 0.15.1 doesn't work with Frigate+
Date: Thu, 08 May 2025 17:20:44 +0000
Message-ID: <402813.c2863761370@nixpkgs.nixlore.dev>
In-Reply-To: <402813@nixpkgs.nixlore.dev>
References: <402813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402813#issuecomment-2863761370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We clear the whole `/var/cache/frigate` directory on startup since 2b56a916ca59813eb73fd12ba42d8c335f21b4ef.

This is a result from the discussion here: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1853221485

I'll have to look into the frigate code to understand the lifetime of the cache directory entries.

In the meantime you can try

```nix
systemd.services.frigate.serviceConfig.CacheDirectory = [ "frigate/model_cache" ];
