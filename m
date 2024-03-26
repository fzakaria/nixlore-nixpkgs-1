From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Tue, 26 Mar 2024 16:14:06 +0000
Message-ID: <281236.rc1539579471@nixpkgs.nixlore.dev>
In-Reply-To: <281236.patch.1beb8edf2797@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev> <281236.patch.1beb8edf2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#discussion_r1539579471
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/change-webroot.diff b/pkgs/servers/web-apps/kavita/change-webroot.diff
> @@ -1,39 +1,69 @@
> [...]
>   using Microsoft.Net.Http.Headers;
> -@@ -298,6 +299,7 @@ public class Startup
> +@@ -333,6 +334,7 @@ public class Startup
> 
>           app.UseStaticFiles(new StaticFileOptions
>           {
> -+            FileProvider = new PhysicalFileProvider("@web_root@"),
> ++            FileProvider = new PhysicalFileProvider("@version@"),

We don't seem to be substituting in `@version@` anywhere. This should probably stay as `@web_root@`?
