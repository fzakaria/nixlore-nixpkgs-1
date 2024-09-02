From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-signal: 0.6.3 -> 0.7.0
Date: Mon, 02 Sep 2024 05:58:00 +0000
Message-ID: <337534.c2323874243@nixpkgs.nixlore.dev>
In-Reply-To: <337534@nixpkgs.nixlore.dev>
References: <337534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337534#issuecomment-2323874243
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should set the default value to `encryption.pickle_key = "mautrix.bridge.e2ee"` if `system.stateVersion` is 24.05 or older.

Why do you think should do that? Current users do not need to take any action, because mautrix-signal migrates pre-0.7.0-configurations.
In case a user wants to migrate their config to the new standard, they get the diff between the default config and their migrated config and put this into their module configuration.

> For 24.11 and newer, we can't rely on the current behavior. Right now, the default value is set to `generate`. This will break when the user updates their mautrix-signal config as this will override the previously generated config and discard the generated pickle key. I think our options are:
>     1. Setting the default value to `encryption.pickle_key = ""`. This will results in a panic when mautrix-signal starts: https://github.com/mautrix/go/blob/79391515ed64f4c39490e39ae694ee9f25a2aee6/bridgev2/matrix/crypto.go#L70

I think we should do that and update the manual accordingly.

> [..] Allow the user to set a `MAUTRIX_SIGNAL_PICKLE_KEY` in their environment variable file that then overrides the value in the same way we are already doing with the double puppet secrets.

Users can already do that since the `preStart` script executes envsubst on the settings file. Nothing to do here.
