From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Thu, 21 Nov 2024 22:37:51 +0000
Message-ID: <357717.c2492494662@nixpkgs.nixlore.dev>
In-Reply-To: <357717@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#issuecomment-2492494662
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/44fe6539a5130376588ceb9425d3b69201d40193/nixos/modules/services/video/frigate.nix#L559
Just as an extra small fix could this be replaced with something like:
```nix
ExecStartPre = pkgs.writeShellScript "frigate-clear-cache" ''
  rm -f /var/cache/frigate/*.mp4
'';
```
Currently I get `frigate.service: Unable to locate executable 'rm': No such file or directory` every time the service starts and I don't think the wildcard expansion works in this context.
