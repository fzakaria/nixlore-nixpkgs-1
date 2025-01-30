From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Thu, 30 Jan 2025 09:15:48 +0000
Message-ID: <375584.c2623930603@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#issuecomment-2623930603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build with clangStdenv (`libui.override { stdenv = clangStdenv; }`) still fails:
```
/build/source/unix/text.c:16:9: error: call to undeclared function 'strcasecmp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   16 |         return strcasecmp(a, b);
      |                ^
/build/source/unix/text.c:16:9: note: did you mean 'g_strcasecmp'?
/nix/store/7r91q2lz5c91wk2f04a6kfswvfbngfmw-glib-2.82.4-dev/include/glib-2.0/glib/gstrfuncs.h:268:23: note: 'g_strcasecmp' declared here
  268 | gint                  g_strcasecmp     (const gchar *s1,
      |                       ^
1 error generated.
```
