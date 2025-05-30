From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.prometheus.exporters.varnish: fails to build
Date: Fri, 30 May 2025 03:10:35 +0000
Message-ID: <400003.c2921107677@nixpkgs.nixlore.dev>
In-Reply-To: <400003@nixpkgs.nixlore.dev>
References: <400003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400003#issuecomment-2921107677
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teatwig, I ran into this tonight too.  I would think duplicating the logic in the varnish exporter module for the instance option would be good, ie:
```
    instance = mkOption {
      type = types.nullOr types.str;
      default =
        if lib.versionOlder config.services.varnish.package.version "7"
        then "/var/run/varnish/${config.networking.hostName}"
        else "/var/run/varnishd";
      defaultText = lib.literalExpression ''
        if versionOlder config.services.varnish.package.version "7"
        then "/var/run/varnish/\${config.networking.hostName}"
        else "/var/run/varnishd"
      '';
      description = ''
        varnishstat -n value.
      '';
    };
```
