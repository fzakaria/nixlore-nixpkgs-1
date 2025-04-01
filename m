From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: n8n 1.75.2 -> 1.90.1
Date: Tue, 01 Apr 2025 13:37:09 +0000
Message-ID: <395182.c2769391050@nixpkgs.nixlore.dev>
In-Reply-To: <395182@nixpkgs.nixlore.dev>
References: <395182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395182#issuecomment-2769391050
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to request ability to install Community Nodes. It currently does not work through GUI (which is not surprising) but I would appreciate if I could install them through Nix config. It would probably be related more to the NixOS module then the package. Something like this:

```nix
services.n8n = {
  enable = true;
  settings = { };
  communityNodes = [
    "n8n-nodes-searxng"
  ];
};
```

Here is the relevant documentation: https://docs.n8n.io/integrations/community-nodes/installation/manual-install/

_Edit_: I have found a workaround - install Node system wide, go to `/var/lib/n8n/.n8n/nodes` and run `npm i n8n-nodes-searxng` but that is obviously not ideal on NixOS.
