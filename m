From: "jaybeckr" <jaybeckr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wp-cli and php83 conflict
Date: Thu, 03 Jul 2025 19:19:31 +0000
Message-ID: <326908.c3033364005@nixpkgs.nixlore.dev>
In-Reply-To: <326908@nixpkgs.nixlore.dev>
References: <326908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326908#issuecomment-3033364005
X-GitHub-Login: jaybeckr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this same issue with dokploy, sort of got around it by moving `wp-cli` to the build phase in `nixpacks.toml`
```
[phases.build]
nixPkgs = ["...", "wp-cli"]
```

which installed 2.6.0, which doesn't have `etc/php.ini`... but also doesn't work with php8.3. Supposedly [2.12.0 is available now](https://www.nixhub.io/packages/wp-cli) - but I can't see a way to specify which version of the package to use (new to nixpacks...)
