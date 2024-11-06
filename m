From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Wed, 06 Nov 2024 15:38:53 +0000
Message-ID: <343618.c2460099508@nixpkgs.nixlore.dev>
In-Reply-To: <343618@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#issuecomment-2460099508
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reviews :smiley: 

> error setting password in keyring: exit status 195

You mean this error on darwin?

Only looking at the [code](https://github.com/ente-io/ente/blob/8e1b6d32ee72ca4cc13ec6779bf3f6cc4676e661/cli/pkg/secrets/secret.go#L33) `ENTE_CLI_SECRETS_PATH` only works if the keyring/secret lookup really fails, like in "no dbus to connect to secret service" (in the sandbox).

Unfortunately [`go-keyring`](https://github.com/zalando/go-keyring) calls on
- darwin: [`/usr/bin/security`](https://github.com/zalando/go-keyring/blob/4e6ecc1e40cf1105719b22318c893cbda2e62bcc/keyring_darwin.go#L43) which seems to work as in returning only `ErrNotFound`
- windows: a [syscall](https://github.com/danieljoos/wincred/blob/28dd5b4a5c520aab6b6e5cd76ff0403d56138d5b/sys.go#L73) by using `github.com/danieljoos/wincred` which I guess would work and return only `ErrNotFound` too

Leading to trying to save the generated secret in the keyring and [failing](https://github.com/ente-io/ente/blob/8e1b6d32ee72ca4cc13ec6779bf3f6cc4676e661/cli/pkg/secrets/secret.go#L52)

Short term I would guard shell completions generation and `tests.version` by `stdenv.buildPlatform.isLinux` and `stdenv.isLinux` respectively?

And I will ask `ente-io` if they can check for `ENTE_CLI_SECRETS_PATH` before calling `keyring.Get`..
