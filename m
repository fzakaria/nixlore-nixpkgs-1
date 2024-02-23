From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: extraOptions always defines a php array, which is incompatible with some apps
Date: Fri, 23 Feb 2024 17:18:08 +0000
Message-ID: <290933.c1961706076@nixpkgs.nixlore.dev>
In-Reply-To: <290933@nixpkgs.nixlore.dev>
References: <290933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290933#issuecomment-1961706076
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with writing `services.nextcloud.extraOptions."memories.exiftool" = ...`?

Implementing magic around that is IMO a bad idea because we'd like to have a mapping of what Nextcloud does in Nix and there are a few options that actually expect nested arrays (e.g. `redis.host`/`redis.port`).
