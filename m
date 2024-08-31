From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-signal: 0.6.3 -> 0.7.0
Date: Sat, 31 Aug 2024 15:13:16 +0000
Message-ID: <337534.c2322928300@nixpkgs.nixlore.dev>
In-Reply-To: <337534@nixpkgs.nixlore.dev>
References: <337534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337534#issuecomment-2322928300
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to start for me:
> 
> ```
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Initializing bridge built_at=0001-01-01T00:00:00Z go_version=go1.22.5 name=mautrix-signal version=0.7.0+dev.unknown
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Initializing libsignal version:0.55.1 component=libsignal file=rust/bridge/ffi/src/logging.rs line=106 target=signal_ffi::logging
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Starting bridge
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Database is up to date current_version=16 db_section=main latest_known_version=16 oldest_compatible_version=9
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Starting Matrix connector
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Database is up to date current_version=6 db_section=matrix_state latest_known_version=6 oldest_compatible_version=3
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Starting HTTP listener address=[::]:29328
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   INF Database is up to date current_version=15 db_section=crypto latest_known_version=15 oldest_compatible_version=15
> Aug 31 16:56:04 korz-tech mautrix-signal[232817]:   FTL Failed to start bridge error="failed to start Matrix connector: the supplied account key is invalid"
> Aug 31 16:56:04 korz-tech systemd[1]: mautrix-signal.service: Main process exited, code=exited, status=1/FAILURE
> ```

I believe this might have something do to with the newly introduced `encryption.pickle_key` parameter

Edit: That was indeed it. mautrix-signal previously used a hardcoded key `"mautrix.bridge.e2ee"`. We should set the default value to `encryption.pickle_key = "mautrix.bridge.e2ee"` if `system.stateVersion` is 24.05 or older.

For 24.11 and newer, we can't rely on the current behavior. Right now, the default value is set to `generate`. This will break when the user updates their mautrix-signal config as this will override the previously generated config and discard the generated pickle key. I think our options are:

1. Setting the default value to `encryption.pickle_key = ""`. This will results in a panic when mautrix-signal starts: https://github.com/mautrix/go/blob/79391515ed64f4c39490e39ae694ee9f25a2aee6/bridgev2/matrix/crypto.go#L70
2. Allow the user to set a `MAUTRIX_SIGNAL_PICKLE_KEY` in their environment variable file that then overrides the value in the same way we are already doing with the double puppet secrets.
