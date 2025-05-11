From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Sun, 11 May 2025 16:32:36 +0000
Message-ID: <367552.c2869969310@nixpkgs.nixlore.dev>
In-Reply-To: <367552@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#issuecomment-2869969310
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a `prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_CLEAR_ALL, 0, 0, 0);` before the `execvp` here https://git.dec05eba.com/gpu-screen-recorder/tree/dbus/client/dbus_client.c?h=5.5.2&id=0ae5b83e476ed6345c536a438ce5d61e60a11f45#n70, seems to work, but definitely feels hacky.
