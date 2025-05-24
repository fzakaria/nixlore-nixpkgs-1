From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Sat, 24 May 2025 21:04:35 +0000
Message-ID: <409348.c2907020804@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2907020804
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, I could finally reproduce it. However it's inconsistent, it only failed 3 out of 10 times. Switching to a system built with a bad commit (2c8d3f48d33929642c1c12cd243df4cc7d2ce434, 2025-04-02, I picked a way older one than y'all reported just to be sure) then a good commit (063f43f2dbdef86376cc29ad646c45c46e93234c, 2025-05-23).

When trying to reproduce this between the suspected PR and a commit right before it, the issue wasn't there 20 out of 20 times. It's possible that it depends on the timing: when I can repro it sometimes, the activation script runs for a few seconds as months of changes require many services to be restarted, but switching between PR and right before it is very fast and the issue doesn't have enough time to manifest

I hope this is not another https://github.com/NixOS/nixpkgs/issues/180175

cc @NixOS/systemd, is there wrong with https://github.com/NixOS/nixpkgs/pull/395551/files#diff-fe3dbf99bfb3aa5d2734ffe15f0adc903fdec49ac9af3bfab4104f80e1b8921bR157? Sometimes when updating nixpkgs to a newer version we get `kgl3a8vqw0ly5k0ff86y0k1kz3aw0g61-glance-start-pre[261578]: install: invalid user 'glance'` for the first time, after that restarting the service works fine forever™ (unless we downgrade to an older nixpkgs and upgrade again)
