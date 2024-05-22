From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicator-display: init & add to Lomiri
Date: Wed, 22 May 2024 19:04:51 +0000
Message-ID: <305516.c2125551913@nixpkgs.nixlore.dev>
In-Reply-To: <305516@nixpkgs.nixlore.dev>
References: <305516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305516#issuecomment-2125551913
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now a test in `lomiri.lomiri-indicator-network` fails with an identical issue:
```
[ RUN      ] TestSecretAgent.MultiSecrets
1716390968.777 GetServerInformation
1716390968.778 RegisterWithCapabilities "com.lomiri.indicator.network.SecretAgent" 0
"/connection/foo" "802-11-wireless-security" () 5
Requesting secret from user
1716390968.782 Notify "lomiri-indicator-network" 0 "wifi-full-secure" "Connect to “the ssid”" "WPA" ["connect_id", "Connect", "cancel_id", "Cancel"] {"x-lomiri-non-shaped-icon": "true", "x-lomiri-private-affirmative-tint": "true", "x-lomiri-private-menu-model": {"actions": {"notifications": "/action/1"}, "busName": ":1.3", "menuPath": "/menu/1"}, "x-lomiri-snap-decisions": "true", "x-lomiri-snap-decisions-timeout": 2147483647} 0
"/connection/foo2" "802-11-wireless-security" () 5
Requesting secret from user
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: invalid (NULL) pointer instance
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: invalid (NULL) pointer instance
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: invalid (NULL) pointer instance
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: invalid (NULL) pointer instance
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
(process:2428): GLib-CRITICAL **: 15:16:08.782: g_hash_table_unref: assertion 'hash_table != NULL' failed
(process:2428): GLib-CRITICAL **: 15:16:08.782: g_main_context_unref: assertion 'context != NULL' failed
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
(process:2428): GLib-GObject-CRITICAL **: 15:16:08.782: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
free(): double free detected in tcache 2
```

Both started failing on Hydra today: [`lomiri.telephony-service`](https://hydra.nixos.org/build/260540921), [`lomiri.lomiri-indicator-network`](https://hydra.nixos.org/build/260438136). Maybe an issue with the latest staging-next merge, I'll look into it tonight. :slightly_frowning_face:

FWIW, `ayatana-indicator-display` itself works fine.
