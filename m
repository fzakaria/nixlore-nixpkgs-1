From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd --user enable` links to `/nix/store/**` directly rather than to `/etc/systemd/user/*`
Date: Fri, 27 Sep 2024 20:05:41 +0000
Message-ID: <344371.c2379973433@nixpkgs.nixlore.dev>
In-Reply-To: <344371@nixpkgs.nixlore.dev>
References: <344371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344371#issuecomment-2379973433
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> systemctl --user enable foo.service
> ```

Why are you running this command? This is imperative and redundant as you've already enabled the service in your declarative config.

While it's not ideal for it to work like this, it should be expected for this to happen as it's imperative config atop of your declarative one.

I don't think that's a use-case that NixOS should cater to.
