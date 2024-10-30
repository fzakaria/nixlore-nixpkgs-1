From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Wed, 30 Oct 2024 03:44:42 +0000
Message-ID: <340558.c2445770301@nixpkgs.nixlore.dev>
In-Reply-To: <340558@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#issuecomment-2445770301
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to remove the tokens option since I didn't think it made sense to be managed declaratively. It's just the `keyPassword` issue that needs resolving now, still not sure how.

the use of ssl via reposilite itself is recommended against and it's instead recommended to just use a proxy like nginx in front of reposilite. in fact, the ssl capabilities are planned to be removed in 4.x and moved to a plugin instead.

See:
> Hey, sorry for late response - I just missed the notification. I'd also personally recommend to just not use the built-in SSL integration, it's good enough to setup it at the proxy level (like Nginx) for all your services.
> https://github.com/dzikoysk/reposilite/issues/2250#issuecomment-2400998614

> | Priority | Domain | Short description | Status |
> |---|---|---|:---:|
> | P2 | SSL | Remove confusing & heavy built-in SSL support (will be replaced with standalone plugin) | ✔️
>
> https://github.com/dzikoysk/reposilite/issues/2224

you *may* also want some mechanism to download reposilite plugins. You can grab all the official plugins from the maven using the pattern `https://maven.reposilite.com/releases/com/reposilite/plugin/${pluginName}/${reposiliteVersion}/${pluginName}-${reposiliteVersion}-all.jar`.

Also, it would be a good idea to configure some way to set the jvm args & max memory for reposilite.
