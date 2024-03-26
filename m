From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Tue, 26 Mar 2024 16:16:42 +0000
Message-ID: <281236.rc1539592262@nixpkgs.nixlore.dev>
In-Reply-To: <281236.patch.1beb8edf2797@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev> <281236.patch.1beb8edf2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#discussion_r1539592262
X-GitHub-Login: nevivurn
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

Similar to above, but:

Kavita will try (and fail) to write to index.html [just below this code](https://github.com/Kareadita/Kavita/blob/f22f30b5a9d9b558b580e57f631ab1fe3032e3f2/API/Startup.cs#L422-L429). I proposed working around this in #263649 by [patching out the function call](https://github.com/NixOS/nixpkgs/pull/263649/files#diff-d3d777b45e2818a4b3cc1a557311de4e6d3d57b18de3533c950198bb5365bcf1R53-R62), unsure if this is another approach to solving this?
