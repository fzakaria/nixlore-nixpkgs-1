From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Sun, 07 Jul 2024 18:08:36 +0000
Message-ID: <325037.c2212526759@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2212526759
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for sure

as a quick example to override `ExecStart` in nix: 

```
serviceConfig = {
  ExecStart = [
    ""
    "${cfg.package}/bin/... etc...";
  ];
};
```

this follows `systemd` rules to erase the impact of a previously set value... [arch wiki](https://wiki.archlinux.org/title/systemd#Examples) writes a bit about this but upstream has more specific details
