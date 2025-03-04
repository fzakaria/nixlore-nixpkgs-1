From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleetctl: init at 4.64.1
Date: Tue, 04 Mar 2025 08:34:32 +0000
Message-ID: <385845.c2696633767@nixpkgs.nixlore.dev>
In-Reply-To: <385845@nixpkgs.nixlore.dev>
References: <385845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385845#issuecomment-2696633767
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a closer look at the issue, it does not seem to be a sandboxing issue. One of the dependency of fleetctl tries to retrieve the home directory with `user.HomeDir` instead of `os.HomeDir()` which leads to issue on macOS.

https://github.com/AbGuthrie/goquery/blob/35a9a6bd0a9041eaa7bdf533bcf9424f343ac578/utils/history.go#L21C31-L21C38

We would need something similar to https://github.com/NixOS/nixpkgs/blob/1b36d2850fd0d71261af2885d11e1bd46d97ab48/pkgs/by-name/he/hetzner-kube/fix-home.patch but since the issue is in one of the dependencies it is going to be annoying. I think skipping the tests on darwin is good enough in this case.
