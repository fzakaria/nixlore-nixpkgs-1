From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Wed, 01 May 2024 21:26:08 +0000
Message-ID: <291484.c2089165067@nixpkgs.nixlore.dev>
In-Reply-To: <291484@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#issuecomment-2089165067
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is kosher by nixpkgs guidelines, but [this commit](https://github.com/espanso/espanso/commit/471c2841977aa650a08a786679adf2697706c69b) is subsequent to the most recent tagged version (2.2.1, targeted by this commit), but it has a (very small) fix that resolves a runtime crash on aarch64-darwin and would be tremendously helpful to have packaged.

Unfortunately there is no definite timeframe for the next release (https://github.com/espanso/espanso/pull/1946#issuecomment-2054211453, https://github.com/espanso/espanso/issues/1928), so it's unclear when a new named version with this fix would appear.

Alternatively, sticking with 2.2.1 but including this patch should work:

```diff
diff --git a/espanso-detect/src/mac/native.mm b/espanso-detect/src/mac/native.mm
index b96d7ac..aa7bcaa 100644
--- a/espanso-detect/src/mac/native.mm
+++ b/espanso-detect/src/mac/native.mm
@@ -137,6 +137,7 @@
         }
     }];
   });
+  return nullptr;
 }
 
 OSStatus hotkey_event_handler(EventHandlerCallRef _next, EventRef evt, void *userData)
```

Could this be considered? Either of the above should close https://github.com/NixOS/nixpkgs/issues/247162
