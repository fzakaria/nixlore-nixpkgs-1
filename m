From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No DNS inside podman containers of gitea-actions-runner
Date: Sun, 08 Sep 2024 10:22:03 +0000
Message-ID: <340479.c2336630216@nixpkgs.nixlore.dev>
In-Reply-To: <340479@nixpkgs.nixlore.dev>
References: <340479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340479#issuecomment-2336630216
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am extremely confident that this is because you set `networking.nameservers = [ "127.0.0.1" "::1" ];` which `podman` discards because `127.0.0.1` in the container is the container itself and not your host's nameserver.

You can configure different nameservers just for `podman`. Please refer to its documentation instead.
