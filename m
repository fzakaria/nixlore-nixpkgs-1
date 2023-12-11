From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Mon, 11 Dec 2023 15:16:57 +0000
Message-ID: <268618.c1850284937@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1850284937
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing depending on `v4l2loopback` besides `v4l2relayd` is `droidcam`. So I suspect the culprit is actually `icamerasrc` since it's part of gstreamer, it causes a rebuild of `gst_all_1` which a lot of things depend on. We can't update that on its own though :(
