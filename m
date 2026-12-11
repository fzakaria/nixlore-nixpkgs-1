From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stalwart_1: load default web interface and spam filter rules from store
Date: Fri, 11 Dec 2026 12:38:44 +0000
Message-ID: <590402.c7620698609@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402#issuecomment-7620698609
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211123844.84CV-4cM-FHb3dPJHyrxZis1Z2fz-0R_RRBWtKr5A48@z>

I think using their provisioniong API with #552103 is a better approach. That doesn't require patching the binary and the webui is just a configuration switch that can even be exchanged during runtime. I've this snippet for that in my test configuration:

```nix
{
  services.stalwart.provision.objects.Application = {
            reconcile = true;
            match = [ "description" ];
            objects = {
              webui = {
                resourceUrl = "file://${config.services.stalwart.package.webui}/webui.zip";
                enable = true;
                description = "Stalwart Web Interface";
                urlPrefix = [
                  "/admin"
                  "/account"
                ];
                oauthScopes = [ ];
              };
            };
          };
}
```

We probably have to figure out how to default to that without requiring the provisioning api in all setups, or perhaps that is the best path forward?
