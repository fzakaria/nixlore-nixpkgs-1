From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: don't login if image exists locally
Date: Sun, 18 Feb 2024 03:04:43 +0000
Message-ID: <288215.c1950862455@nixpkgs.nixlore.dev>
In-Reply-To: <288215@nixpkgs.nixlore.dev>
References: <288215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288215#issuecomment-1950862455
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds My original problem (the issue I link in this PR) is that I don't want the service to fail when it can't login to the registry when the image is already available locally, which can happen when the registry is down or the DNS is not up yet (not sure why my system reached `network-online.target` before DNS is up).

Maybe I should add another option? Something like `virtualisation.oci-containers.containers.<name>.login.alwaysLogin` as `boolean`?

Please let me know your thoughts so I can update this PR, thanks before.
