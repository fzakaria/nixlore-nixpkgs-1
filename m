From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 19:55:52 +0000
Message-ID: <298757.rc1552345864@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1552345864
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  postInstall = "ln -sr $out/libexec $out/bin";
> +
> +  meta = {
> +    description = "Uptime check plugin for Sensu/Nagios/others";
> +    homepage = "https://github.com/madrisan/nagios-plugins-uptime";
> +    license = lib.licenses.gpl3Only;

https://github.com/madrisan/nagios-plugins-uptime/blob/51822dacd1d404b3eabf3b4984c64b2475ed6f3b/src/check_uptime.c#L7-L10

```suggestion
    license = lib.licenses.gpl3Plus;
```
