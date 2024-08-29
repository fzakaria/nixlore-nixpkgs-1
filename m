From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.05] kanidm: 1.2.3 -> 1.3.3
Date: Thu, 29 Aug 2024 18:13:53 +0000
Message-ID: <336528.c2318545821@nixpkgs.nixlore.dev>
In-Reply-To: <336528@nixpkgs.nixlore.dev>
References: <336528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336528#issuecomment-2318545821
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anybody else has a crashing service after this?

```
Aug 29 18:16:58 hetzner6 systemd[1]: Started kanidm identity management daemon.
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 📜 Using config file: "/nix/store/smfy8q5pbq4hfxd3p8l27v3asnqvi8gg-server.toml"
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: Log filter: Info
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 00000000-0000-0000-0000-000000000000 WARN     🚧 [warn]: WARNING: /nix/store/smfy8q5pbq4hfxd3p8l27v3asnqvi8gg-server.toml has 'everyone' permission bits in the mode. This could be a security risk ...
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Running in server mode ...
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Starting kanidm with configuration: address: [::1]:18822, domain: erictapen.name, ldap address: [::1]:636, origin: https://auth.erictapen.name admin bind path: /run/kanidmd/sock, thread count: 8, dbpath: /var/lib/kanidm/kanidm.db, arcsize: AUTO, max request size: 262144b, trust X-Forwarded-For: false, with TLS: true, online_backup: enabled: true - schedule: 00 22 * * * versions: 0 path: /var/lib/kanidm/backups, integration mode: false, console output format: Text log_level: inforole: write replica, replication: disabled, otel_grpc_url: None
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 INFO     system_initialisation [ 41.5ms | 22.61% / 100.00% ]
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 INFO     ┝━ initialise_schema_core [ 30.7ms | 74.03% ]
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 INFO     ┕━ initialise_domain_info [ 1.39ms | 3.36% ]
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 ERROR       ┝━ 🚨 [error]: invalid attribute type refers | event_tag_id: 1 | e: InvalidAttributeName("refers")
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 INFO        ┝━ ｉ [info]: regenerating domain token encryption key | event_tag_id: 10
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 INFO        ┝━ ｉ [info]: regenerating domain es256 private key | event_tag_id: 10
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 INFO        ┝━ ｉ [info]: regenerating domain cookie key | event_tag_id: 10
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 ERROR       ┝━ 🚨 [error]: es256_private_key_der domain_local - not found in the list of valid attributes for this set of classes ["builtin", "domain_info", "key_object", "key_object_internal", "key_object_jwe_a128gcm", "key_object_jwt_es256", "object", "system"] - valid attributes are ["class", "description", "domain_development_taint", "domain_display_name", "domain_ldap_basedn", "domain_name", "domain_ssid", "domain_uuid", "entry_managed_by", "key_internal_data", "key_provider", "last_modified_cid", "ldap_allow_unix_pw_bind", "name", "patch_level", "uuid", "version"] | event_tag_id: 1
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 ERROR       ┝━ 🚨 [error]: Schema Violation in validation of modify_pre_apply AttributeNotValidForClass("es256_private_key_der") | event_tag_id: 1
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 93ba5f63-102c-4ddc-9b41-b3f026bb3ee2 ERROR       ┕━ 🚨 [error]: initialise_domain_info -> result Err(SchemaViolation(AttributeNotValidForClass("es256_private_key_der"))) | event_tag_id: 1
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 00000000-0000-0000-0000-000000000000 ERROR    🚨 [error]: Unable to setup query server or idm server -> SchemaViolation(AttributeNotValidForClass("es256_private_key_der"))
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: 00000000-0000-0000-0000-000000000000 ERROR    🚨 [error]: Failed to start server core!
Aug 29 18:16:58 hetzner6 kanidmd[3838821]: Logging pipeline completed shutdown
Aug 29 18:16:58 hetzner6 systemd[1]: kanidm.service: Main process exited, code=exited, status=1/FAILURE
Aug 29 18:16:58 hetzner6 systemd[1]: kanidm.service: Failed with result 'exit-code'.
```

I don't really care, as it was just a dev setup, but I'm wondering wether this poses a bigger problem? Running on NixOS 24.05.
