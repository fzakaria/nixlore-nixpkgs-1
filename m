From: "kwshi" <kwshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mautrix-whatsapp: broken config generation
Date: Sun, 25 May 2025 07:14:57 +0000
Message-ID: <407670.c2907658785@nixpkgs.nixlore.dev>
In-Reply-To: <407670@nixpkgs.nixlore.dev>
References: <407670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407670#issuecomment-2907658785
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this same issue on 24.11. I think I've roughly identified the cause of the issue, which is that the current default `settings` option value follows an obsolete/legacy format, and that causes the mautrix-whatsapp bridge to "migrate" the settings on launch. In doing so it probably assumes that the entire config follows the legacy format and so ignores newer keys (e.g. `encryption` `backfill` `double_puppet`) which get overridden with plain defaults.

relevant code:
- nixos mautrix-whatsapp module default settings object https://github.com/NixOS/nixpkgs/blob/f09dede81861f3a83f7f06641ead34f02f37597f/nixos/modules/services/matrix/mautrix-whatsapp.nix#L17-L47
- code in mautrix-whatsapp giving a clue that there is some config file migrating action https://github.com/mautrix/whatsapp/blob/c9f1e9cb77a01731b53459b3325a89c3cce32b3d/cmd/mautrix-whatsapp/main.go#L31
- code in mautrix go framework indicating that "legacy" detection is basically checking whether the settings contains a `appservice.database` key (which the current nixos config has) https://github.com/mautrix/go/blob/89fad2f462145ea13fdd05c062de9b5bd3fc193d/bridgev2/bridgeconfig/upgrade.go#L19-L25
- code in mautrix go framework that seems to specify how the `encryption.allow` property is getting populated: https://github.com/mautrix/go/blob/89fad2f462145ea13fdd05c062de9b5bd3fc193d/bridgev2/bridgeconfig/legacymigrate.go#L146

also, when i run the mautrix-whatsapp service i do see the log message "Migrating legacy bridge config" which indicates that this is probably what's happening to cause some settings to get overridden. as a quick hot patch, i wonder if you could try setting `settings.bridge.encryption.allow = true` instead of `settings.encryption.allow = true`, since according to the last snippet it looks like the legacy migration code expects this property to be set in `bridge.encryption.allow`.
