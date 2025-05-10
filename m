From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: include extensions for GNOME 48
Date: Sat, 10 May 2025 10:23:48 +0000
Message-ID: <405612.c2868726892@nixpkgs.nixlore.dev>
In-Reply-To: <405612@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612#issuecomment-2868726892
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't know why the order is changing.

In Python, the dictionaries are ordered based on the order of insertion. Since the `package_name_registry` is built from `extensions.json`, which is sorted by extension’s numeric id on e.g.o, `fuzzy-clock` was added before `battery-time` if we include 1281 that maxes out on GNOME 45 but after if we omit 1281:

```json
, {"uuid": "Fuzzy_Clock@dallagi", "pname": "fuzzy-clock", "link": "https://extensions.gnome.org/extension/202/fuzzy-clock/", "shell_version_map": { "38": {} } }
, {"uuid": "fuzzy-clock@keepawayfromfire.co.uk", "pname": "fuzzy-clock", "link": "https://extensions.gnome.org/extension/1281/fuzzy-clock/", "shell_version_map": { "38": {}, "40": {}, "41": {}, "42": {}, "43": {}, "45": {} } }
, {"uuid": "batime@martin.zurowietz.de", "pname": "battery-time", "link": "https://extensions.gnome.org/extension/1475/battery-time/", "shell_version_map": { "40": {}, "41": {}, "42": {}, "43": {}, "44": {}, "45": {}, "46": {}, "47": {}, "48": {} } }
, {"uuid": "FuzzyClock@johngoetz", "pname": "fuzzy-clock", "link": "https://extensions.gnome.org/extension/4771/fuzzy-clock/", "shell_version_map": { "40": {}, "41": {}, "42": {}, "43": {}, "44": {}, "45": {}, "46": {}, "47": {} } }
, {"uuid": "batterytime@typeof.pw", "pname": "battery-time", "link": "https://extensions.gnome.org/extension/5425/battery-time/", "shell_version_map": { "43": {}, "44": {}, "45": {}, "46": {}, "47": {}, "48": {} } }
, {"uuid": "FuzzyClock@fire-man-x", "pname": "fuzzy-clock", "link": "https://extensions.gnome.org/extension/7056/fuzzy-clock/", "shell_version_map": { "45": {}, "46": {}, "47": {}, "48": {} } }
, {"uuid": "battery-time@eetumos.github.com", "pname": "battery-time", "link": "https://extensions.gnome.org/extension/7999/battery-time/", "shell_version_map": { "47": {}, "48": {} } }
```
