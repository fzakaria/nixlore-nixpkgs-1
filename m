From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maubot: update plugins
Date: Thu, 11 Jul 2024 17:10:10 +0000
Message-ID: <326349.patch.3540fd9414de@nixpkgs.nixlore.dev>
In-Reply-To: <326349@nixpkgs.nixlore.dev>
References: <326349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326349/commits/3540fd9414de73d2b22eed95486d9f3273261d5e
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/maubot/plugins/generated.json  | 271 ++++++++++++++----
 .../networking/maubot/plugins/generated.nix   |   2 +-
 2 files changed, 217 insertions(+), 56 deletions(-)

diff --git a/pkgs/tools/networking/maubot/plugins/generated.json b/pkgs/tools/networking/maubot/plugins/generated.json
index 7051bf3e5b50..e6ae4abdb883 100644
--- a/pkgs/tools/networking/maubot/plugins/generated.json
+++ b/pkgs/tools/networking/maubot/plugins/generated.json
@@ -116,17 +116,17 @@
     "attrs": {
       "meta": {
         "changelog": "https://github.com/coffeebank/coffee-maubot/releases",
-        "description": "An anime/manga bot for Matrix. Search anime, manga (manhwa/manhua), and light novels from Anilist. See series info, status, and episodes/chapters.",
+        "description": "An anime/manga bot for Matrix. Search anime, manga (manhwa/manhua), and light novels. See series info, status, episodes/chapters, and tags. Search Anilist, MangaDex, and Batoto.",
         "downloadPage": "https://github.com/coffeebank/coffee-maubot/releases",
         "homepage": "https://github.com/coffeebank/coffee-maubot/tree/master/animemanga"
       },
       "postPatch": "cd animemanga"
     },
     "github": {
-      "hash": "sha256-k+M/Wk4nyXUZBJxmxQr64dPp3rK7i1oQeLFtncle3dI=",
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
       "owner": "coffeebank",
       "repo": "coffee-maubot",
-      "rev": "b25112508d65f7560910e67d3074dd60f4048821"
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
     },
     "manifest": {
       "database": false,
@@ -140,7 +140,7 @@
       "modules": [
         "animemanga"
       ],
-      "version": "0.1.1.216"
+      "version": "0.2.0.66"
     }
   },
   "antithread": {
@@ -201,36 +201,36 @@
       "version": "1.0.0"
     }
   },
-  "bard": {
+  "awareness-bot": {
     "attrs": {
       "meta": {
-        "changelog": "https://github.com/ser/maubot-bard/releases",
-        "description": "Allow your maubot instance to return queries from Google(TM) Bard(TM) pseudoAI",
-        "downloadPage": "https://github.com/ser/maubot-bard/releases",
-        "homepage": "https://github.com/ser/maubot-bard/",
-        "license": "MIT"
+        "changelog": "https://github.com/besendorf/awareness-bot/releases",
+        "description": "maubot plugin that helps moderate a matrix room by muting users that use foul language",
+        "downloadPage": "https://github.com/besendorf/awareness-bot/releases",
+        "homepage": "https://github.com/besendorf/awareness-bot",
+        "license": "AGPL-3.0-only"
       }
     },
     "github": {
-      "hash": "sha256-E8pz71wfH+SmFNzBcPUrnqK0xs7wlyB6SaRXH/PDqKw=",
-      "owner": "ser",
-      "repo": "maubot-bard",
-      "rev": "4ff3ce8d86ed19c973dee89228779fed74811341"
+      "hash": "sha256-ZXmsDQSr07M46BLRmSnKw1KkBwCQt7Ki6dPx9oxunwE=",
+      "owner": "besendorf",
+      "repo": "awareness-bot",
+      "rev": "a7d77491c371e189f8fac7f8c2ff31ac48c32e08"
     },
     "manifest": {
       "config": true,
-      "dependencies": [
-        "bardapi"
-      ],
+      "database": true,
+      "database_type": "asyncpg",
       "extra_files": [
         "base-config.yaml"
       ],
-      "id": "sergevictor.eu.maubot.bard",
-      "main_class": "BardPlugin",
+      "id": "org.besendorf.awarenessbot",
+      "main_class": "Awareness",
+      "maubot": "0.1.0",
       "modules": [
-        "bard"
+        "awarenessbot"
       ],
-      "version": "0.99.100"
+      "version": "1.0.0"
     }
   },
   "characterai": {
@@ -310,10 +310,10 @@
       "postPatch": "cd choose"
     },
     "github": {
-      "hash": "sha256-k+M/Wk4nyXUZBJxmxQr64dPp3rK7i1oQeLFtncle3dI=",
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
       "owner": "coffeebank",
       "repo": "coffee-maubot",
-      "rev": "b25112508d65f7560910e67d3074dd60f4048821"
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
     },
     "manifest": {
       "database": false,
@@ -533,6 +533,36 @@
       "version": "3.0.0"
     }
   },
+  "gemini": {
+    "attrs": {
+      "meta": {
+        "changelog": "https://github.com/shanks219/maubot-gemini-bot/releases",
+        "description": "A simple gemini-pro chatbot.",
+        "downloadPage": "https://github.com/shanks219/maubot-gemini-bot/releases",
+        "homepage": "https://github.com/shanks219/maubot-gemini-bot/"
+      }
+    },
+    "github": {
+      "hash": "sha256-mPKPksfgK1eyCiqqxC3/mPKEwVXjVAMYz8PHf78l7wk=",
+      "owner": "shanks219",
+      "repo": "maubot-gemini-bot",
+      "rev": "v0.1.0"
+    },
+    "manifest": {
+      "config": true,
+      "extra_files": [
+        "base-config.yaml"
+      ],
+      "id": "com.shanks.matrix.bot.gemini",
+      "license": "MIT",
+      "main_class": "GeminiBot",
+      "maubot": "0.1.0",
+      "modules": [
+        "geminibot"
+      ],
+      "version": "1.0.0"
+    }
+  },
   "gifme": {
     "attrs": {
       "meta": {
@@ -715,10 +745,10 @@
       }
     },
     "github": {
-      "hash": "sha256-twvVeMD2nRwpazc21inbdr6mUjMXJ4T6v5ieNrwB+O4=",
+      "hash": "sha256-UWJGvLs/zrg3pNtZjc2PLNZfmiWl7QWGesyjojljXeQ=",
       "owner": "ser",
       "repo": "maubot-hateheif",
-      "rev": "52cf166960ac3fb71d291e13d5f3621caa9d7af1"
+      "rev": "64b36a2447c6bb3bedc25e8afd85abde60c3d755"
     },
     "manifest": {
       "config": true,
@@ -838,10 +868,10 @@
       "postPatch": "cd jadict"
     },
     "github": {
-      "hash": "sha256-k+M/Wk4nyXUZBJxmxQr64dPp3rK7i1oQeLFtncle3dI=",
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
       "owner": "coffeebank",
       "repo": "coffee-maubot",
-      "rev": "b25112508d65f7560910e67d3074dd60f4048821"
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
     },
     "manifest": {
       "database": false,
@@ -855,7 +885,7 @@
       "modules": [
         "jadict"
       ],
-      "version": "0.1.0.10"
+      "version": "0.1.1.12"
     }
   },
   "join": {
@@ -919,6 +949,44 @@
       "version": "1.0.1"
     }
   },
+  "kodict": {
+    "attrs": {
+      "meta": {
+        "changelog": "https://github.com/coffeebank/coffee-maubot/releases",
+        "description": "A Korean dictionary Matrix bot for searching and translating Korean vocabulary (Hangul/Hangeul, Hanja). Searches National Institute of Korean Language's Korean-English Learners' Dictionary (\ud55c\uad6d\uc5b4\uae30\ucd08\uc0ac\uc804).",
+        "downloadPage": "https://github.com/coffeebank/coffee-maubot/releases",
+        "homepage": "https://github.com/coffeebank/coffee-maubot/tree/master/kodict"
+      },
+      "postPatch": "cd kodict"
+    },
+    "github": {
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
+      "owner": "coffeebank",
+      "repo": "coffee-maubot",
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
+    },
+    "manifest": {
+      "database": false,
+      "dependencies": [
+        "cssselect",
+        "kodict-core",
+        "korean-romanizer",
+        "krdict.py@git+https://github.com/coffeebank/krdict.py",
+        "lxml"
+      ],
+      "extra_files": [
+        "base-config.yaml"
+      ],
+      "id": "coffee.maubot.kodict",
+      "license": "AGPL-3.0-or-later",
+      "main_class": "KodictBot",
+      "maubot": "0.1.0",
+      "modules": [
+        "kodict"
+      ],
+      "version": "0.1.0.366"
+    }
+  },
   "ldap-ad-inviterbot": {
     "attrs": {
       "meta": {
@@ -954,6 +1022,68 @@
       "version": "0.1.6"
     }
   },
+  "ldap-inviter": {
+    "attrs": {
+      "meta": {
+        "changelog": "https://github.com/davidmehren/maubot-ldap-inviter/releases",
+        "description": "A maubot plugin to invite users to Matrix rooms according to LDAP groups",
+        "downloadPage": "https://github.com/davidmehren/maubot-ldap-inviter/releases",
+        "homepage": "https://github.com/davidmehren/maubot-ldap-inviter"
+      }
+    },
+    "github": {
+      "hash": "sha256-eLbAFGQ/WGXvL8N4B1MW9Q4mY5axXl8PEdIEYtmiyb0=",
+      "owner": "davidmehren",
+      "repo": "maubot-ldap-inviter",
+      "rev": "ece581ba397df0030f65eeccbe141b7fc3fcfb19"
+    },
+    "manifest": {
+      "config": true,
+      "extra_files": [
+        "base-config.yaml"
+      ],
+      "id": "de.herrmehren.ldap-inviter",
+      "license": "MIT",
+      "main_class": "LDAPInviterBot",
+      "maubot": "0.1.0",
+      "modules": [
+        "inviter"
+      ],
+      "version": "0.0.1"
+    }
+  },
+  "llm": {
+    "attrs": {
+      "meta": {
+        "changelog": "https://github.com/brokensandals/maubot-llm/releases",
+        "description": "Allows chatting with LLMs running on OpenAI-compatible servers (including local instances like LM Studio). Can use different backends, models, and system prompts per room.",
+        "downloadPage": "https://github.com/brokensandals/maubot-llm/releases",
+        "homepage": "https://github.com/brokensandals/maubot-llm"
+      }
+    },
+    "github": {
+      "hash": "sha256-b/zFfgZPaODyyfk8ZgU+fihgqbsuxspGQj+oDmG3Nqc=",
+      "owner": "brokensandals",
+      "repo": "maubot-llm",
+      "rev": "fc527836acf57cad90020d2dc0127a44ae7f73bd"
+    },
+    "manifest": {
+      "config": true,
+      "database": true,
+      "database_type": "asyncpg",
+      "extra_files": [
+        "base-config.yaml"
+      ],
+      "id": "net.brokensandals.llm",
+      "license": "MIT",
+      "main_class": "LlmBot",
+      "maubot": "0.1.0",
+      "modules": [
+        "maubot_llm"
+      ],
+      "version": "1.0.0"
+    }
+  },
   "local-stt": {
     "attrs": {
       "meta": {
@@ -1056,10 +1186,10 @@
       }
     },
     "github": {
-      "hash": "sha256-qtGGCaATIzJMRhLWzFN0kSa6P/tlckCkxatKEfXyi0E=",
+      "hash": "sha256-dSsCmDAKfr1HyxiOUb+ogB86FRzuRYJIZ4/vk+PP8r8=",
       "owner": "edwardsdean",
       "repo": "maubot_metric_bot",
-      "rev": "0.0.4"
+      "rev": "0.0.5"
     },
     "manifest": {
       "database": false,
@@ -1070,7 +1200,7 @@
       "modules": [
         "metric"
       ],
-      "version": "0.0.4"
+      "version": "0.0.5"
     }
   },
   "ntfy": {
@@ -1259,6 +1389,36 @@
       "version": "3.0.1"
     }
   },
+  "pretix-inviter": {
+    "attrs": {
+      "meta": {
+        "changelog": "https://github.com/fedora-infra/maubot-pretix-invite/blob/v0.3.2/CHANGELOG.md",
+        "description": "A maubot plugin for inviting event participants from the pretix ticketing platform into a matrix room",
+        "downloadPage": "https://github.com/fedora-infra/maubot-pretix-invite/releases",
+        "homepage": "https://github.com/fedora-infra/maubot-pretix-invite"
+      }
+    },
+    "github": {
+      "hash": "sha256-KgWGvZ7QHcH0/u6+kodW8MAXtco4MM5MpbKscW903nQ=",
+      "owner": "fedora-infra",
+      "repo": "maubot-pretix-invite",
+      "rev": "v0.3.2"
+    },
+    "manifest": {
+      "config": true,
+      "extra_files": [
+        "base-config.yaml"
+      ],
+      "id": "org.fedoraproject.maubot.events",
+      "license": "MIT",
+      "main_class": "EventManagement",
+      "modules": [
+        "event_helper"
+      ],
+      "version": "0.3.2",
+      "webapp": true
+    }
+  },
   "random-quote": {
     "attrs": {
       "meta": {
@@ -1331,10 +1491,10 @@
       }
     },
     "github": {
-      "hash": "sha256-GfroQ7iaBfN8WClORrkYccPHq8FsKupZtYKJvHGZg1o=",
+      "hash": "sha256-IKuOJFBfSC4sKSKoD+MuvuLBrsAMhs/PC1qYb5nP5jk=",
       "owner": "ajkessel",
       "repo": "reacjibot",
-      "rev": "v0.7.4"
+      "rev": "v2.7.14"
     },
     "manifest": {
       "extra_files": [
@@ -1347,7 +1507,7 @@
       "modules": [
         "reacjibot"
       ],
-      "version": "0.7.4"
+      "version": "2.7.14"
     }
   },
   "reactbot": {
@@ -1590,10 +1750,10 @@
       "postPatch": "cd send-custom-html"
     },
     "github": {
-      "hash": "sha256-k+M/Wk4nyXUZBJxmxQr64dPp3rK7i1oQeLFtncle3dI=",
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
       "owner": "coffeebank",
       "repo": "coffee-maubot",
-      "rev": "b25112508d65f7560910e67d3074dd60f4048821"
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
     },
     "manifest": {
       "database": false,
@@ -1607,7 +1767,7 @@
       "modules": [
         "sendcustomhtml"
       ],
-      "version": "0.1.0.6"
+      "version": "0.2.0.256"
     }
   },
   "social-media-download": {
@@ -1620,10 +1780,10 @@
       }
     },
     "github": {
-      "hash": "sha256-RMyQzGz2Z4m9FN0Nt5E6Tj0yZarysygCtvEZDfG143M=",
+      "hash": "sha256-naHY6f034uGnPIHidI7WXjcf2h/t0IYaPkO5QfKkXMs=",
       "owner": "ggogel",
       "repo": "SocialMediaDownloadMaubot",
-      "rev": "1.2.0"
+      "rev": "1.4.2"
     },
     "manifest": {
       "config": true,
@@ -1639,7 +1799,7 @@
         "instaloader",
         "socialmediadownload"
       ],
-      "version": "1.2.0"
+      "version": "1.4.2"
     }
   },
   "songwhip": {
@@ -1799,17 +1959,17 @@
     "attrs": {
       "meta": {
         "changelog": "https://github.com/coffeebank/coffee-maubot/releases",
-        "description": "Get the time in specific cities. Check timezones.  !timein New York  (Python 3.9+) (Python <3.9 requires pytz, fuzzywuzzy)",
+        "description": "Get the time in specific cities. Check timezones.  !timein America/New_York  (Python 3.9+)",
         "downloadPage": "https://github.com/coffeebank/coffee-maubot/releases",
         "homepage": "https://github.com/coffeebank/coffee-maubot/tree/master/timein"
       },
       "postPatch": "cd timein"
     },
     "github": {
-      "hash": "sha256-k+M/Wk4nyXUZBJxmxQr64dPp3rK7i1oQeLFtncle3dI=",
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
       "owner": "coffeebank",
       "repo": "coffee-maubot",
-      "rev": "b25112508d65f7560910e67d3074dd60f4048821"
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
     },
     "manifest": {
       "database": false,
@@ -1892,10 +2052,10 @@
       }
     },
     "github": {
-      "hash": "sha256-8ZAH9Kn0EQYY9gLx48gF+aEsFOdlZlrbUIvLMP0uwi4=",
+      "hash": "sha256-Gm90IsokLEhbWGksHgjSQNBY/WOpccqfKJTmwD2cvBE=",
       "owner": "yoxcu",
       "repo": "maubot-token",
-      "rev": "v1.1.0"
+      "rev": "v1.1.1"
     },
     "manifest": {
       "config": true,
@@ -1911,7 +2071,7 @@
       "modules": [
         "tokenbot"
       ],
-      "version": "1.1.0"
+      "version": "1.1.1"
     }
   },
   "translate": {
@@ -1953,16 +2113,17 @@
       }
     },
     "github": {
-      "hash": "sha256-WlrFt+uj6E7Ecg+3KW6fjrMXSUP5YFA5ZyitvBON3pA=",
+      "hash": "sha256-CMEwzkvHnBpFUg7HssAF7ga221XCQlU/dScMy7JhmuQ=",
       "owner": "jeffcasavant",
       "repo": "MaubotTrumpTweet",
-      "rev": "v1.1.2"
+      "rev": "v1.1.3"
     },
     "isPoetry": true,
     "manifest": {
       "database": false,
       "dependencies": [
-        "Pillow>=9.0.1, <10.0.0"
+        "Pillow>=9.3.0, <10.0.0",
+        "asyncpg>=0.26.0"
       ],
       "extra_files": [
         "res/font/Roboto-Black.ttf",
@@ -2021,7 +2182,7 @@
       "modules": [
         "trumptweet"
       ],
-      "version": "1.1.2"
+      "version": "1.1.3"
     }
   },
   "twilio": {
@@ -2128,10 +2289,10 @@
       "postPatch": "cd urlpreview"
     },
     "github": {
-      "hash": "sha256-k+M/Wk4nyXUZBJxmxQr64dPp3rK7i1oQeLFtncle3dI=",
+      "hash": "sha256-dKSXBwkIVFnoTcjXQXPf8xdzP44VZR8Bq3KQhsBpABA=",
       "owner": "coffeebank",
       "repo": "coffee-maubot",
-      "rev": "b25112508d65f7560910e67d3074dd60f4048821"
+      "rev": "f2329cf643a80fc7200fd225ba697fea639f2e99"
     },
     "manifest": {
       "database": false,
@@ -2187,10 +2348,10 @@
       }
     },
     "github": {
-      "hash": "sha256-GGbd7PvW2P0u1h7Cp1GMuEg3uQ0osZBWWHzSW524aBc=",
+      "hash": "sha256-FdUM+h64/wc+IT/5MYgvaJe9xk059Jiut1KJ48vTWuc=",
       "owner": "jkhsjdhjs",
       "repo": "maubot-webhook",
-      "rev": "v0.2.0"
+      "rev": "v0.3.0"
     },
     "manifest": {
       "config": true,
@@ -2207,7 +2368,7 @@
       "modules": [
         "plugin"
       ],
-      "version": "0.2.0",
+      "version": "0.3.0",
       "webapp": true
     }
   },
diff --git a/pkgs/tools/networking/maubot/plugins/generated.nix b/pkgs/tools/networking/maubot/plugins/generated.nix
index 241151eb6ca0..1ac34284ab54 100644
--- a/pkgs/tools/networking/maubot/plugins/generated.nix
+++ b/pkgs/tools/networking/maubot/plugins/generated.nix
@@ -19,7 +19,7 @@ let
   resolveDeps = deps: map
     (name:
       let
-        packageName = builtins.head (builtins.match "([^~=<>]*).*" name);
+        packageName = builtins.head (builtins.match "([^~=<>@]*).*" name);
         lower = lib.toLower packageName;
         dash = builtins.replaceStrings ["_"] ["-"] packageName;
         lowerDash = builtins.replaceStrings ["_"] ["-"] lower;
