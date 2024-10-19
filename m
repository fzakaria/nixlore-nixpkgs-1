From: "ercao" <ercao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp-1.7.0: fails to start - systemctl complains about the service file
Date: Sat, 19 Oct 2024 13:49:23 +0000
Message-ID: <349759.c2423879157@nixpkgs.nixlore.dev>
In-Reply-To: <349759@nixpkgs.nixlore.dev>
References: <349759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349759#issuecomment-2423879157
X-GitHub-Login: ercao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make a overlay like this 
```nix
tlp = prev.tlp.overrideAttrs (old: {
    makeFlags = (old.makeFlags or [ ]) ++ [
      "TLP_ULIB=/lib/udev"
      "TLP_NMDSP=/lib/NetworkManager/dispatcher.d"
      "TLP_SYSD=/lib/systemd/system"
      "TLP_SDSL=/lib/systemd/system-sleep"
      "TLP_ELOD=/lib/elogind/system-sleep"
      "TLP_CONFDPR=/share/tlp/deprecated.conf"
      "TLP_FISHCPL=/share/fish/vendor_completions.d"
      "TLP_ZSHCPL=/share/zsh/site-functions"
    ];
};
```
