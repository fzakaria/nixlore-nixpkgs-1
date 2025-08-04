From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.139.0
Date: Mon, 04 Aug 2025 21:39:31 +0000
Message-ID: <404971.c3152480001@nixpkgs.nixlore.dev>
In-Reply-To: <404971@nixpkgs.nixlore.dev>
References: <404971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404971#issuecomment-3152480001
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dtomvan, thanks for trying to revive the Scrypted package! It seems you have resolved the node-pty issue?

A few things come to mind while using the [full Docker file](https://github.com/koush/scrypted/blob/main/install/docker/Dockerfile.full) as a baseline.

For all features to work smoothly, Scrypted expects all binaries to be in place. This includes GStreamer for the GStreamer plugin and the Coral package from Google for Coral Edge TPU usage, which is only compatible with Python 3.9. How was this solved in your solution? I was unable to install [Python 3.9 and the coral package](https://github.com/NixOS/nixpkgs/pull/373883#issuecomment-2645840984) in parallel, which made it impossible to meet the NixOS requirements.

I would also expect a few more environment variables to be present, such as `SCRYPTED_CAN_RESTART`, `SCRYPTED_VOLUME`, and `SCRYPTED_INSTALL_PATH`. Aren't these necessary for Scrypted to function without issues?
