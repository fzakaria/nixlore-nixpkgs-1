From: "aftix" <aftix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix freshrss cli flag names in the systemd service
Date: Fri, 25 Oct 2024 21:32:33 +0000
Message-ID: <350857.c2438910662@nixpkgs.nixlore.dev>
In-Reply-To: <350857@nixpkgs.nixlore.dev>
References: <350857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350857#issuecomment-2438910662
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange, as far as I can tell looking at the upstream repo, you're right in that they're going from _ to -, but i have been consistently getting 

```
FreshRSS error: unknown options: auth-type, base-url, default-user
Usage: reconfigure.php --default_user admin ( --auth_type form --environment production --base_url https://rss.example.net --allow_robots --language en --title FreshRSS --allow_anonymous --allow_anonymous_refresh --api_enabled --db-type mysql --db-host localhost:3306 --db-user freshrss --db-password dbPassword123 --db-base freshrss --db-prefix freshrss_ --disable_update )
```

Every time freshrss-config.service (causing the service to fail) for at least a month now on the unstable channel, and this PR fixes it, i'm not sure why.
