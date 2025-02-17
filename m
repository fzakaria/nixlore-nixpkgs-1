From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.av: 13.1.0 -> 14.1.0
Date: Mon, 17 Feb 2025 02:18:58 +0000
Message-ID: <380750.c2661806235@nixpkgs.nixlore.dev>
In-Reply-To: <380750@nixpkgs.nixlore.dev>
References: <380750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380750#issuecomment-2661806235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exhibits API breakages in the stream component. E.g.

```patch
diff --git a/homeassistant/components/stream/worker.py b/homeassistant/components/stream/worker.py
index c196e57baa4..591cda629ae 100644
--- a/homeassistant/components/stream/worker.py
+++ b/homeassistant/components/stream/worker.py
@@ -51,7 +51,7 @@ NEGATIVE_INF = float("-inf")
 
 def redact_av_error_string(err: av.FFmpegError) -> str:
     """Return an error string with credentials redacted from the url."""
-    parts = [str(err.type), err.strerror]  # type: ignore[attr-defined]
+    parts = [str(err.errno), err.strerror]  # type: ignore[attr-defined]
     if err.filename:
         parts.append(redact_credentials(err.filename))
     return ", ".join(parts)
