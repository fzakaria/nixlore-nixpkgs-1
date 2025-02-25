From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: drop useless `user` and `group` option
Date: Tue, 25 Feb 2025 09:23:37 +0000
Message-ID: <384844.c2681269625@nixpkgs.nixlore.dev>
In-Reply-To: <384844@nixpkgs.nixlore.dev>
References: <384844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384844#issuecomment-2681269625
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two reasons why I am against dropping these options:

1. Setting User and Group to manually allocated users while DynamicUser=true is explicitly allowed by systemd. In such a case, DynamicUser=true still enables some additional hardening options but doesn't allocate any user or group.
2. In particular, changing the group can be useful when combined with the unix socket listening mode, so it can be set to the group of the reverse proxy. When changing the Group to an existing group, DynamicUser also requires the User to already exist, which is why we currently just pre-allocate both, but still set DynamicUser for its auto-enabled hardening options.
