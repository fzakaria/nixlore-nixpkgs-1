From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Tue, 27 May 2025 16:35:16 +0000
Message-ID: <385193.c2913243160@nixpkgs.nixlore.dev>
In-Reply-To: <385193@nixpkgs.nixlore.dev>
References: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193#issuecomment-2913243160
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yay, more failing tests... again. I'm pretty sure we had this earlier too. You can try disabling the tests for now like this:
```nix
(netbox-documents.overridePythonAttrs {
  dependencies = [
    (drf-extra-fields.overridePythonAttrs {
      doCheck = false;
    })
  ];
})
```
instead of https://github.com/soulwhisper/nix-config/blob/main/hosts/_modules/nixos/services/netbox/default.nix#L58

I'll take a look at it, when I have some spare time.
