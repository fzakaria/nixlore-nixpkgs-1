From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 16:22:14 +0000
Message-ID: <414776.c2952725343@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952725343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If used via HTTP intentionally, it shoud be possible to allow these requests. Extending CSRF_TRUSTED_ORIGINS may be an option.

This variable is also configured to the value of `services.pretalx.settings.site.url` and not a configuration supported by Pretalx itself.

https://github.com/pretalx/pretalx/blob/f23056c3322bcef91f658b02229e510132846395/src/pretalx/settings.py#L155

https://github.com/pretalx/pretalx/blob/f23056c3322bcef91f658b02229e510132846395/src/pretalx/settings.py#L116

https://github.com/pretalx/pretalx/blob/f814ae6b4ea5dfe44d66f41793726930464dc616/src/pretalx/common/settings/config.py#L29-L32
