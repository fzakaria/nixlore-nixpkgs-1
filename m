From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.plot: init at 0.103.0-unstable-2025-06-11
Date: Thu, 26 Jun 2025 11:51:48 +0000
Message-ID: <420202.rc2168883120@nixpkgs.nixlore.dev>
In-Reply-To: <420202.patch.49f5a9e80966@nixpkgs.nixlore.dev>
References: <420202@nixpkgs.nixlore.dev> <420202.patch.49f5a9e80966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420202#discussion_r2168883120
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/plot.nix b/pkgs/shells/nushell/plugins/plot.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with lib; {
> +    description = "Nushell plugin for plotting a list as a line graph";
> +    mainProgram = "nu_plugin_plot";
> +    homepage = "https://github.com/Euphrasiologist/nu_plugin_plot";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ timon ];
> +    platforms = platforms.all;
> +  };

And now the final boss, `with lib`
```suggestion
  meta = {
    description = "Nushell plugin for plotting a list as a line graph";
    mainProgram = "nu_plugin_plot";
    homepage = "https://github.com/Euphrasiologist/nu_plugin_plot";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ timon ];
    platforms = lib.platforms.all;
  };
```
