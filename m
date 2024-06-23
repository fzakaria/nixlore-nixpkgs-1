From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy: pipewire connection fails
Date: Sun, 23 Jun 2024 23:44:13 +0000
Message-ID: <307061.c2185362707@nixpkgs.nixlore.dev>
In-Reply-To: <307061@nixpkgs.nixlore.dev>
References: <307061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307061#issuecomment-2185362707
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mopidy is run as a system service as its own user `mopidy` and thus has no access to the pipewire service which is by default started as a user service. You either need to run pipewire as a system service with `services.pipewire.systemWide` and add the `mopidy` user to the `pipewire` group or run mopidy via home-manager as a user service instead. It depends on your use case: Choose the system service on a server (and maybe even use alsa directly) or the user service via home-manager on a workstation.
