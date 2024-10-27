From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Sun, 27 Oct 2024 18:03:39 +0000
Message-ID: <310138.c2440120056@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#issuecomment-2440120056
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During NixCon 2024 I was able to try this module with @MatthewCroughan's Ultraleap Motion Camera and while the control panel recognized the device, it was unable to actually open the camera stream.

When keeping the service stopped, I was able to get a single frame of its camera using guvcview, before it errored out.

When the service is running it replaces the `uvcvideo` driver of the camera with `usbfs`. I am not sure if this is intended behavior.

Perhaps it is and this is just a permission issue? I sadly didn't have enough time to debug this.
