From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [changedetection-io] bad default environment variables setting HIDE_REFERER=true
Date: Sat, 07 Sep 2024 11:27:13 +0000
Message-ID: <335542.c2335158046@nixpkgs.nixlore.dev>
In-Reply-To: <335542@nixpkgs.nixlore.dev>
References: <335542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335542#issuecomment-2335158046
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem  
setting `behindProxy` to `false` works for me   
  
my config:  
```nix
  services = {

    nginx.virtualHosts."changedetection.${config.networking.domain}" = {
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        proxyPass = "http://127.0.0.1:${toString config.services.changedetection-io.port}";
      };
    };

    changedetection-io = {
      enable = true;
      behindProxy = false; #setting seems buggy: when enabled nothing works 🤷
      # datastorePath = "/var/lib/changedetection-io"; #default
      # port = 5000; #default
      baseURL = "https://changedetection.${config.networking.domain}";
    };

  };
```
