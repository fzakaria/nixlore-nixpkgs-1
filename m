From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Mon, 09 Sep 2024 12:13:48 +0000
Message-ID: <334557.c2337960181@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2337960181
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that Renovate can run several minutes if not tens of minutes, so if it's stuck in `activating` for all of that time, it may confuse users.

but that's the correct behaviour, consider if you want to order some other service After `renovate` - the only way systemd will know to do the right thing is if `renovate` is Type=oneshot, the process ends, and then the next jobs/service is started.
