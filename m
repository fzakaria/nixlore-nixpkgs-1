From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 15:51:08 +0000
Message-ID: <404891.c2894980389@nixpkgs.nixlore.dev>
In-Reply-To: <404891@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#issuecomment-2894980389
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my config at the moment:
```nix
  services.opencloud = {
    enable = true;
    port = 8100;
    url = "https://localhost:8100";
  };
```

So `services.opencloud.port` overrides the `proxy` service's port, not the `web` service's port, I didn't notice it, thanks.
However yes, the port 9100 is taken by the prometheus `node` exporter on my system. So isn't there a NixOS option for changing the `web`'s port? Do you believe there should be?

However isn't there a page with all the options you can set using environment variables? It would be handy, I'm trying to understand how to change the `web`'s port. Probably if you haven't linked it in the docs there isn't :(
