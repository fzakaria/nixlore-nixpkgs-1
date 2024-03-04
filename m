From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound: checkconf fails when remote-control is enabled
Date: Mon, 04 Mar 2024 12:54:34 +0000
Message-ID: <293001.c1976521356@nixpkgs.nixlore.dev>
In-Reply-To: <293001@nixpkgs.nixlore.dev>
References: <293001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293001#issuecomment-1976521356
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks to be caused by `control-enable: yes` which causes `unbound-checkconf` to verify that the certificate and key files exist: https://github.com/NLnetLabs/unbound/blob/be626f7c5330dc414a582a04b537ea79d5c452fb/smallapp/unbound-checkconf.c#L910-L922

You can get around this for now by disabling configuration checking with `services.unbound.checkconf = false`.

I'm not quite sure how you're ending up with `control-enable: yes` - the only ways it can be set are either directly (i.e. `services.unbound.settings.remote-control.control-enable = true`) or by setting `services.unbound.localControlSocketPath`. Is the configuration in your original post your full configuration for unbound?

This is most likely a bug in #287299.
