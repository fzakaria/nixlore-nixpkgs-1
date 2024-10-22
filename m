From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: avoid restarts and reload whenever possible
Date: Tue, 22 Oct 2024 19:00:11 +0000
Message-ID: <349604.c2430025429@nixpkgs.nixlore.dev>
In-Reply-To: <349604@nixpkgs.nixlore.dev>
References: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604#issuecomment-2430025429
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although this requires `nginx` to be in `environment.systemPackages`

It wouldn't, we don't need it to be in any global path. While the global path also behaves like that, what we actually need is *any* path that is only changed when the executable changes. We could just let systemd-tmpfilesd symlink it to `/run/nginx/executable` for instance.
