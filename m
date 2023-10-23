From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: readd settings.device.<name>.introducer option
Date: Mon, 23 Oct 2023 15:41:41 +0000
Message-ID: <262191.c1775487385@nixpkgs.nixlore.dev>
In-Reply-To: <262191@nixpkgs.nixlore.dev>
References: <262191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262191#issuecomment-1775487385
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syncthing module uses the API, so only options which are present in your configuration are synced to the config.xml.
The code you posted:
```
      devices.server = {
        id = "V5AV6D5-5ITLYTL-35UHX6S-LKMFZ6U-FVGLEZP-EFGGR3R-O6AVGG7-ONT5MQE";
        autoAcceptFolders = true;
        introducer = true;
      };
```

should work already without this PR merged. In a freeform module we would just add the option for documentation sake. Also, if we really want to add this option, it should default to none as it is then removed from the API payload and the currently set value would persist. This is important because otherwise we would always override it to false if people would set it imperatively as in using the webinterface.
