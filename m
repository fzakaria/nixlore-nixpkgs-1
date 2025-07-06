From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_net: 0.16.0 -> 0.18.0
Date: Sun, 06 Jul 2025 09:34:52 +0000
Message-ID: <422848.c3041249256@nixpkgs.nixlore.dev>
In-Reply-To: <422848@nixpkgs.nixlore.dev>
References: <422848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422848#issuecomment-3041249256
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused about that second commit you added, indicating that the build failed for PG18 - but r-ryantm's post shows that it built fine with PG18 without that commit already. Where did it fail, exactly?

While reviewing I wondered why there's a `-Wno-error` and if it's still needed (I think a general `-Wno-error` is generally not a great idea anyways -- especially since it overrides flags setup by the upstream build system) and realized that it can be removed for postgresql 13 up to 17. So for a while this seems to have been not needed at all.

Only for postgresql 18 I got a build failure with the removal, so I added a much less intrusive flag.

I can also move this off to another PR if you prefer, just figured it's small enough to include it here.
