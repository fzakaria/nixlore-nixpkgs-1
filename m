From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Thu, 02 May 2024 10:08:48 +0000
Message-ID: <302136.c2090086360@nixpkgs.nixlore.dev>
In-Reply-To: <302136@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#issuecomment-2090086360
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @savyajha,
thank you, for your great work packing firelfy-iii for us! I already tried to set it up using your module and might provide some little feedback on this:

In the current implementation nix fails (even when bundled nginx is not used) without setting the parameter `firefly-iii.virtualHost`. Especially when using a reverse proxy, a default value of `localhost` just works fine in my setups.
```
… while evaluating the option `firefly.services.firefly-iii.virtualHost':
error: The option `firefly.services.firefly-iii.virtualHost' is used but not defined.
```

Also `app.js` got delivered without correct mime-type, so the web app is broken when the `X-Content-Type-Options: nosniff` header is set. I'm still working out what's causing it, maybe someone else will stumble across it.
