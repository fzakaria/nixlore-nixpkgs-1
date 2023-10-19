From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Thu, 19 Oct 2023 16:49:18 +0000
Message-ID: <261745.rc1365849458@nixpkgs.nixlore.dev>
In-Reply-To: <261745@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1365849458
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torrentstream/0001-allow-setting-listen-address.patch b/pkgs/by-name/to/torrentstream/0001-allow-setting-listen-address.patch
> @@ -0,0 +1,22 @@
> [...]
> + var webPort = string.IsNullOrEmpty ( webPortValue ) ? 0 : Convert.ToInt32 ( webPortValue );
> +@@ -48,7 +50,7 @@ var options = new WebApplicationOptions {
> + var builder = WebApplication.CreateBuilder ( options );
> + builder.WebHost.ConfigureKestrel (
> +     options => {
> +-        options.ListenLocalhost ( GlobalConfiguration.Port );
> ++        options.Listen(System.Net.IPAddress.Parse(listenAddres),GlobalConfiguration.Port);
> +         options.Limits.KeepAliveTimeout = TimeSpan.FromMinutes ( 10 );

```suggestion
+var listenAddress = Environment.GetEnvironmentVariable ( "LISTEN_ADDR" );
+listenAddress = string.IsNullOrEmpty(listenAddress) ? "127.0.0.1" : listenAddress;
 var webPortValue = Environment.GetEnvironmentVariable ( "WEB_PORT" );
 var downloadDirectory = Environment.GetEnvironmentVariable ( "DOWNLOAD_PATH" );
 var webPort = string.IsNullOrEmpty ( webPortValue ) ? 0 : Convert.ToInt32 ( webPortValue );
@@ -48,7 +50,7 @@ var options = new WebApplicationOptions {
 var builder = WebApplication.CreateBuilder ( options );
 builder.WebHost.ConfigureKestrel (
     options => {
-        options.ListenLocalhost ( GlobalConfiguration.Port );
+        options.Listen(System.Net.IPAddress.Parse(listenAddress),GlobalConfiguration.Port);
         options.Limits.KeepAliveTimeout = TimeSpan.FromMinutes ( 10 );
```
