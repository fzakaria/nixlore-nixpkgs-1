From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: patch netrc parsing bug for password-only entries
Date: Fri, 24 Jan 2025 11:45:45 +0000
Message-ID: <376126.c2612333522@nixpkgs.nixlore.dev>
In-Reply-To: <376126@nixpkgs.nixlore.dev>
References: <376126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376126#issuecomment-2612333522
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating the failure of test 2005.

**UPD:**

Looks like the test expects crlf endings, which got removed when I created the patch. Updating the patch.

```
 2005: protocol FAILED:
--- log/check-expected  2025-01-24 12:38:37.036695499 +0000
+++ log/check-generated 2025-01-24 12:38:37.036695499 +0000
@@ -1,6 +1,6 @@
-GET / HTTP/1.1[LF]
-Host: 127.0.0.1:35703[LF]
-Authorization: Basic OjV1cDNyNTNjcjM3[LF]
-User-Agent: curl/8.11.1[LF]
-Accept: */*[LF]
-[LF]
+GET / HTTP/1.1[CR][LF]
+Host: 127.0.0.1:35703[CR][LF]
+Authorization: Basic OjV1cDNyNTNjcjM3[CR][LF]
+User-Agent: curl/8.11.1[CR][LF]
+Accept: */*[CR][LF]
+[CR][LF]
```
