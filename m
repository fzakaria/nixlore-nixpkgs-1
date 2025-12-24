From: "sorz" <sorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Wed, 24 Dec 2025 14:58:49 +0000
Message-ID: <389055.c3690033108@nixpkgs.nixlore.dev>
In-Reply-To: <389055@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#issuecomment-3690033108
X-GitHub-Login: sorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A less intrusive way maybe just setting `RuntimeDirectory=caddy` and `environment.CADDY_ADMIN = "/run/caddy/admin.sock"` on its systemd service. 

Environment variable `CADDY_ADMIN` just change the default setting, which make caddy server safe by default. And if user want to or have already set `admin` in anywhere, Caddyfile or JSON, they can do it and the change of default setting won't affect them.
