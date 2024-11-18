From: "jsternberg" <jsternberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 18 Nov 2024 15:53:15 +0000
Message-ID: <262427.c2483444611@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-2483444611
X-GitHub-Login: jsternberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed this on a local setup and I think the cause is likely missing dependencies. I tried to install the camera ffmpeg plugin and it failed to launch `sh`. I added `bash` to the list of packages in the path for the systemd service and it worked.

Likely, this configuration will need to have something like `extraPackages` to add extra things to the path. I haven't tried it yet, but I assume the ffmpeg plugin likely invokes ffmpeg so I'll likely need to add ffmpeg to the homebridge service path.
