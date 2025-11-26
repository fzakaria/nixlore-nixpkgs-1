From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atop: systemd service ignores certain `settings` due to hardcoded defaults
Date: Wed, 26 Nov 2025 08:55:30 +0000
Message-ID: <398287.c3580225616@nixpkgs.nixlore.dev>
In-Reply-To: <398287@nixpkgs.nixlore.dev>
References: <398287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398287#issuecomment-3580225616
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an ugly but working workaround:
```nix
{
  environment.etc = {
    "default/atop" = {
      text = ''
        LOGINTERVAL=60
      '';
    };
  };
}
```
