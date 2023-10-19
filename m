From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Thu, 19 Oct 2023 16:51:53 +0000
Message-ID: <261745.rc1365852267@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1365849458@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1365849458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1365852267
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

This is the first time I've added a suggestion on top of a patch, and I have to say I'm amazed to be looking at a diff diff
