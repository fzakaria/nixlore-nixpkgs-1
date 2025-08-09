From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add plainRedirectExtraConfig
Date: Sat, 09 Aug 2025 16:47:53 +0000
Message-ID: <340170.rc2264851993@nixpkgs.nixlore.dev>
In-Reply-To: <340170.rc2051717702@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev> <340170.rc2051717702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170#discussion_r2264851993
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -320,6 +320,15 @@ with lib;
>        '';
>      };
>  
> +    extraConfigForceSSL = mkOption {

For reference, I found these names in the `nixos` directory (I run those commands on this branch, so it's a little older than `master` but I don't think it should change much).
```console
$ rg "extra\w+Config" -o -I --no-line-number --no-heading | sort -u
extraAutochangerConfig
extraCgroupConfig
extraClientConfig
extraDatabaseConfig
extraDbConfig
extraDeviceConfig
extraDevicesConfig
extraDirectorConfig
extraGlobalConfig
extraHttpdConfig
extraInstallerConfig
extraKafkaConfig
extraKubeletConfig
extraKubeProxyConfig
extraMessagesConfig
extraModprobeConfig
extraMpiConfig
extraNetworkConfig
extraNfsdConfig
extraPerEntryConfig
extraPluginConfig
extraPlugstackConfig
extraPrepareConfig
extraServerConfig
extraShellConfig
extraStorageConfig
extraStructuredConfig
$ rg "\w+ExtraConfig" -o -I --no-line-number --no-heading | sort -u
defaultExtraConfig
fabsExtraConfig
generateExtraConfig
jumperExtraConfig
listenerExtraConfig
mkExtraConfig
pluginExtraConfig
rserverExtraConfig
rsessionExtraConfig
rttablesExtraConfig
structuredExtraConfig
warnAboutExtraConfig
yourExtraConfig
$ rg "extraConfig\w+" -o -I --no-line-number --no-heading | sort -u
extraConfigBeforePlugins
extraConfigFile
extraConfigFiles
extraConfigPaths
extraConfigPkg
extraConfigPkgFromFiles
extraConfiguration
extraConfigurations
```
So it seems like the `<something>ExtraConfig` variant is more common than `extraConfig<something>`.

I can't find a nice name :thinking:. Maybe `plainRedirectExtraConfig` or `tlsRedirectExtraConfig`? For now, I've renamed it to `plainRedirectExtraConfig`.
