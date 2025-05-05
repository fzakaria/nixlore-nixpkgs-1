From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Mon, 05 May 2025 18:13:26 +0000
Message-ID: <404187.rc2073938426@nixpkgs.nixlore.dev>
In-Reply-To: <404187.r2815646009@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.r2815646009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2073938426
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/version.patch b/pkgs/by-name/su/suwayomi-server/version.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -10,7 +10,7 @@ import java.io.BufferedReader
> + const val MainClass = "suwayomi.tachidesk.MainKt"
> + 
> + // should be bumped with each stable release
> +-val getTachideskVersion = { "v2.0.${getCommitCount()}" }
> ++val getTachideskVersion = { "v@version@" }
> + 
> + val webUIRevisionTag = "r2467"

This line might pose problem if we try to setup an automatic update (as the patch seems to be permanent). Would you see an other way to do it without mentioning `webUIRevisionTag`?
