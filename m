From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: listen to all ipv6 when enabled
Date: Sun, 22 Jun 2025 14:47:00 +0000
Message-ID: <418904.c2994256314@nixpkgs.nixlore.dev>
In-Reply-To: <418904@nixpkgs.nixlore.dev>
References: <418904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418904#issuecomment-2994256314
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking some more, the OS must be handling it fine because I can see that it is bound to `::` and because the request reaches nginx at all.

Therefore the problem must be in nginx's routing. Looking around on the internet I see predominantly `::` including nginx's docs: https://nginx.org/en/docs/http/ngx_http_core_module.html#listen. nginx also states that it does its own matching on the `listen` block. Regardless the default should behave as expected.
