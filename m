From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Mon, 14 Oct 2024 21:22:38 +0000
Message-ID: <346219.c2412365453@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2412365453
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that strategy could work to use Caddy instead of nginx. Another approach would be to reverse-proxy the nginx-provided http server with Caddy.

> There's also no port option making it pretty hard to set up any reverse proxy with this service.

The port nginx uses can be configured by adjusting the listeners on the [created nginx virtual host](https://github.com/NixOS/nixpkgs/commit/b21bec17eb4c94cd993f8fc7fa356c68dd8a33d7).

I don't think it makes sense for the freshrss module to provide configurations for more than one web server. That would add additional maintenance overhead and complexity. There are available workarounds if individuals would like to replace or wrap nginx in their particular configurations. I'm in favor of closing this issue.
