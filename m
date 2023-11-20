From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grocy: can't set all settings declaratively
Date: Mon, 20 Nov 2023 23:28:33 +0000
Message-ID: <266852.c1819968397@nixpkgs.nixlore.dev>
In-Reply-To: <266852@nixpkgs.nixlore.dev>
References: <266852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266852#issuecomment-1819968397
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've just noticed that [grocy.md](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/grocy.md#settings-module-services-grocy-settings) documents a way to set custom options by adding them to the end of `config.php`. Grocy itself also does actually pull in `config-dist.php`, meaning that we aren't missing any defaults (anything not defined in `config.php` is added by `config-dist.php`):

https://github.com/grocy/grocy/blob/8f52aaeadce14ea0ee1de4514acc1d27287e42c5/app.php#L16
