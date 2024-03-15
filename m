From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Fri, 15 Mar 2024 15:07:49 +0000
Message-ID: <295927.c1999868217@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-1999868217
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I shall clarify this a bit more:

I already provide `services.timesyncd.servers = [ ]` so no ntp servers shall be set. Nevertheless there are still those fallback ntp servers.
There are networks in which those preconfigured fallback ntps are not reachable and no others are reachable and/or configured. In this case there is quite a lot of noise in the system log where systemd-timesyncd complains about failed or timed out ntp requests.
