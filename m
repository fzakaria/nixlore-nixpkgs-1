From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Tue, 16 Apr 2024 18:01:50 +0000
Message-ID: <298757.rc1567758627@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1567758627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      prePatch = with lib; ''
> +        rm -rf GLPlugin
> +        ln -s ${glplugin} GLPlugin
> +        substituteInPlace plugins-scripts/Makefile.am \
> +          --replace-fail /bin/cat  ${getBin coreutils}/bin/cat \
> +          --replace-fail /bin/echo ${getBin coreutils}/bin/echo \
> +          --replace-fail /bin/grep ${getBin gnugrep}/bin/grep \
> +          --replace-fail /bin/sed  ${getBin gnused}/bin/sed

```suggestion
          --replace-fail /bin/cat  ${getExe' coreutils "cat"} \
          --replace-fail /bin/echo ${getExe' coreutils "echo"} \
          --replace-fail /bin/grep ${getExe gnugrep} \
          --replace-fail /bin/sed  ${getExe gnused}
```
