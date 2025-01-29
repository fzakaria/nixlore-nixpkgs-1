From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Wed, 29 Jan 2025 11:02:48 +0000
Message-ID: <376176.c2621323343@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2621323343
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a quick whirl and got up to the failure with sandboxing, that you mentioned. I added two fixes, feel free to pull into your PR: https://github.com/bendlas/nixpkgs/compare/c21b41c634aff425f48d894012aaa51a32430c73...32ee8403354945f4580558ea3ef0fc29e5373c97

- the documentation build broke due to
  - the settings type being wrong
  - sandboxing violations (fixed with `defaultText`)
- when starting the first time with sandboxing, systemd could not mount the `grist-core/docs` folder
  - fixed by adding docs as a state directory

**EDIT** probably disregard the state dir change, there are other issues with sandboxed operation in the state directory, related to user mapping and permission. I only got to there, when I ran with DynamicUsers=false
