From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.syncthing-indicator: cannot find syncthing config
Date: Thu, 09 Oct 2025 22:31:54 +0000
Message-ID: <387334.c3387681830@nixpkgs.nixlore.dev>
In-Reply-To: <387334@nixpkgs.nixlore.dev>
References: <387334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387334#issuecomment-3387681830
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it running not using `services.syncthing` and following config:

```nix
systemd.user.services.syncthing = {
  overrideStrategy = "asDropin";
  serviceConfig.ExecStart = [ "" "${pkgs.syncthing}/bin/syncthing -no-restart -no-browser" ];
  wantedBy = [ "graphical-session.target" ];
};
```
