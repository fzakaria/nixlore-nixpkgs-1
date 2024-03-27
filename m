From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Wed, 27 Mar 2024 04:15:58 +0000
Message-ID: <281236.rc1540435973@nixpkgs.nixlore.dev>
In-Reply-To: <281236.rc1539592262@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev> <281236.rc1539592262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#discussion_r1540435973
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/change-webroot.diff b/pkgs/servers/web-apps/kavita/change-webroot.diff
> @@ -1,39 +1,69 @@
> [...]
>               HttpsCompression = HttpsCompressionMode.Compress,
>               OnPrepareResponse = ctx =>
> +@@ -394,7 +396,7 @@ public class Startup
> +         try
> +         {
> +             var htmlDoc = new HtmlDocument();
> +-            var indexHtmlPath = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot", "index.html");
> ++            var indexHtmlPath = Path.Combine("@version@", "index.html");

Seems like this is the best idea so far, so I integrated the change.
