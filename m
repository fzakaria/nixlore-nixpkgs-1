From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Fri, 21 Feb 2025 14:10:22 +0000
Message-ID: <383897.rc1965535943@nixpkgs.nixlore.dev>
In-Reply-To: <383897.patch.1bf74aee3ce2@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.patch.1bf74aee3ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r1965535943
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
> @@ -0,0 +1,243 @@
> [...]
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.haven;
> +in

If it were me. I would want to have access to the default settings easily though `config.services.haven.settings`, so instead lets define `defaultConfig` and use the apply option from `lib.mkOption` to merge the attrs. 

```suggestion
let
  defaultConfig = {
        OWNER_NPUB = cfg.ownerNpub;
        RELAY_URL = cfg.relayUrl;
        RELAY_PORT = toString cfg.port;
        RELAY_BIND_ADDRESS = "0.0.0.0"; # Can be set to a specific IP4 or IP6 address ("" for all interfaces)
        DB_ENGINE = "badger"; # badger, lmdb (lmdb works best with an nvme, otherwise you might have stability issues)
        LMDB_MAPSIZE = toString 0; # 0 for default (currently ~273GB), or set to a different size in bytes, e.g. 10737418240 for 10GB
        BLOSSOM_PATH = "blossom/";

        ## Private Relay Settings
        PRIVATE_RELAY_NAME = " ${cfg.ownerName}'s private relay";
        PRIVATE_RELAY_NPUB = cfg.ownerNpub;
        PRIVATE_RELAY_DESCRIPTION = "A safe place to store my drafts and ecash";
        PRIVATE_RELAY_ICON = "https://i.nostr.build/6G6wW.gif";

        ## Private Relay Rate Limiters
        PRIVATE_RELAY_EVENT_IP_LIMITER_TOKENS_PER_INTERVAL = toString 50;
        PRIVATE_RELAY_EVENT_IP_LIMITER_INTERVAL = toString 1;
        PRIVATE_RELAY_EVENT_IP_LIMITER_MAX_TOKENS = toString 100;
        PRIVATE_RELAY_ALLOW_EMPTY_FILTERS = "true";
        PRIVATE_RELAY_ALLOW_COMPLEX_FILTERS = "true";
        PRIVATE_RELAY_CONNECTION_RATE_LIMITER_TOKENS_PER_INTERVAL = toString 3;
        PRIVATE_RELAY_CONNECTION_RATE_LIMITER_INTERVAL = toString 5;
        PRIVATE_RELAY_CONNECTION_RATE_LIMITER_MAX_TOKENS = toString 9;

        ## Chat Relay Settings
        CHAT_RELAY_NAME = " ${cfg.ownerName}'s chat relay";
        CHAT_RELAY_NPUB = cfg.ownerNpub;
        CHAT_RELAY_DESCRIPTION = "a relay for private chats";
        CHAT_RELAY_ICON = "https://i.nostr.build/6G6wW.gif";
        CHAT_RELAY_WOT_DEPTH = toString 3;
        CHAT_RELAY_WOT_REFRESH_INTERVAL_HOURS = toString 24;
        CHAT_RELAY_MINIMUM_FOLLOWERS = toString 3;

        ## Chat Relay Rate Limiters
        CHAT_RELAY_EVENT_IP_LIMITER_TOKENS_PER_INTERVAL = toString 50;
        CHAT_RELAY_EVENT_IP_LIMITER_INTERVAL = toString 1;
        CHAT_RELAY_EVENT_IP_LIMITER_MAX_TOKENS = toString 100;
        CHAT_RELAY_ALLOW_EMPTY_FILTERS = "false";
        CHAT_RELAY_ALLOW_COMPLEX_FILTERS = "false";
        CHAT_RELAY_CONNECTION_RATE_LIMITER_TOKENS_PER_INTERVAL = toString 3;
        CHAT_RELAY_CONNECTION_RATE_LIMITER_INTERVAL = toString 3;
        CHAT_RELAY_CONNECTION_RATE_LIMITER_MAX_TOKENS = toString 9;

        ## Outbox Relay Settings
        OUTBOX_RELAY_NAME = " ${cfg.ownerName}'s outbox relay";
        OUTBOX_RELAY_NPUB = cfg.ownerNpub;
        OUTBOX_RELAY_DESCRIPTION = "a relay and Blossom server for public messages and media";
        OUTBOX_RELAY_ICON = "https://i.nostr.build/6G6wW.gif";

        ## Outbox Relay Rate Limiters
        OUTBOX_RELAY_EVENT_IP_LIMITER_TOKENS_PER_INTERVAL = toString 10;
        OUTBOX_RELAY_EVENT_IP_LIMITER_INTERVAL = toString 60;
        OUTBOX_RELAY_EVENT_IP_LIMITER_MAX_TOKENS = toString 100;
        OUTBOX_RELAY_ALLOW_EMPTY_FILTERS = "false";
        OUTBOX_RELAY_ALLOW_COMPLEX_FILTERS = "false";
        OUTBOX_RELAY_CONNECTION_RATE_LIMITER_TOKENS_PER_INTERVAL = toString 3;
        OUTBOX_RELAY_CONNECTION_RATE_LIMITER_INTERVAL = toString 1;
        OUTBOX_RELAY_CONNECTION_RATE_LIMITER_MAX_TOKENS = toString 9;

        ## Inbox Relay Settings
        INBOX_RELAY_NAME = " ${cfg.ownerName}'s inbox relay";
        INBOX_RELAY_NPUB = cfg.ownerNpub;
        INBOX_RELAY_DESCRIPTION = "send your interactions with my notes here";
        INBOX_RELAY_ICON = "https://i.nostr.build/6G6wW.gif";
        INBOX_PULL_INTERVAL_SECONDS = toString 600;

        ## Inbox Relay Rate Limiters
        INBOX_RELAY_EVENT_IP_LIMITER_TOKENS_PER_INTERVAL = toString 10;
        INBOX_RELAY_EVENT_IP_LIMITER_INTERVAL = toString 1;
        INBOX_RELAY_EVENT_IP_LIMITER_MAX_TOKENS = toString 20;
        INBOX_RELAY_ALLOW_EMPTY_FILTERS = "false";
        INBOX_RELAY_ALLOW_COMPLEX_FILTERS = "false";
        INBOX_RELAY_CONNECTION_RATE_LIMITER_TOKENS_PER_INTERVAL = toString 3;
        INBOX_RELAY_CONNECTION_RATE_LIMITER_INTERVAL = toString 1;
        INBOX_RELAY_CONNECTION_RATE_LIMITER_MAX_TOKENS = toString 9;

        ## Import Settings
        IMPORT_START_DATE = "2025-01-01";
        IMPORT_QUERY_INTERVAL_SECONDS = toString 600;
        IMPORT_SEED_RELAYS_FILE = "${pkgs.writeText "relays_import.json" (
          builtins.toJSON cfg.importRelays
        )}";

        ## Backup Settings
        BACKUP_PROVIDER = "none"; # s3, none (or leave blank to disable)
        BACKUP_INTERVAL_HOURS = toString 1;

        ## Generic S3 Bucket Backup Settings - REQUIRED IF BACKUP_PROVIDER="s3"
        S3_ACCESS_KEY_ID = "access";
        S3_SECRET_KEY = "secret";
        S3_ENDPOINT = "nyc3.digitaloceanspaces.com";
        S3_REGION = "nyc3";
        S3_BUCKET_NAME = "backups";

        ## Blastr Settings
        BLASTR_RELAYS_FILE = "${pkgs.writeText "relays_blastr.json" (builtins.toJSON cfg.blastrRelays)}";
      };

  cfg = config.services.haven;
in
```
