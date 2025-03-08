From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: fix startup issue by disabling GPU acceleration
Date: Sat, 08 Mar 2025 11:23:17 +0000
Message-ID: <387225.c2708218216@nixpkgs.nixlore.dev>
In-Reply-To: <387225@nixpkgs.nixlore.dev>
References: <387225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387225#issuecomment-2708218216
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this might be a solution. There is a simpler way to add the flag, though:

```patch
diff --git a/src/utils.py b/src/utils.py
index f0ebe34..8e23f02 100644
--- a/src/utils.py
+++ b/src/utils.py
@@ -149,6 +149,8 @@ def get_webdriver(proxy: dict = None) -> WebDriver:
     # https://peter.sh/experiments/chromium-command-line-switches/#use-gl
     options.add_argument('--use-gl=swiftshader')
 
+    options.add_argument('--disable-gpu')
+
     language = os.environ.get('LANG', None)
     if language is not None:
         options.add_argument('--accept-lang=%s' % language)
```

Adding this patch allowed me to pass the smoke test (`flaresolverr.tests.smoke-test`).
