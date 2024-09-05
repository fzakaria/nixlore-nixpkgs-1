From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 18:37:49 +0000
Message-ID: <339865.c2332400804@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2332400804
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, can confirm the service does not automatically start after enabling. 

These rules must need some work, but I'll have to read more or just start playing with it.

```
      wantedBy = mkIf cfg.autoStart [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
```
