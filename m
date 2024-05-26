From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 26 May 2024 00:25:58 +0000
Message-ID: <287923.c2131787603@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2131787603
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `serverConfig` isn't able to handle >4 levels of nesting. I'm getting this error:

```
error: evaluation aborted with the following error message: 'generators.mkValueStringDefault: attrsets not supported: {
   CategorySavePathChanged = false;
   DefaultSavePathChanged = false;
 }'
```


It's reproducible with this setup:

```nix
{
    services.qbittorrent = {
        enable = true;
        webuiPort = 8082;
        torrentingPort = 4096;
        serverConfig = {
            BitTorrent = {
                Session = {
                    DisableAutoTMMTriggers = {
                        CategorySavePathChanged = false;
                        DefaultSavePathChanged = false;
                    };
                };
            };
            Network = {
                Proxy = {
                    HostnameLookupEnabled = false;
                    Profiles = {
                        BitTorrent = true;
                        Misc = true;
                        RSS = true;
                    };
                };
            };
        };
    };
}
```
