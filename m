From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nebula: Systemd Service cannot access key file [permission denied] making module unusable
Date: Fri, 04 Apr 2025 21:14:47 +0000
Message-ID: <396108.c2779742893@nixpkgs.nixlore.dev>
In-Reply-To: <396108@nixpkgs.nixlore.dev>
References: <396108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396108#issuecomment-2779742893
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see the issue. Nebula keys are intended to be in /etc; I usually make an /etc/nebula or get my secret manager to deploy it there and then make sure it's got the nebula-${network} user and group. The unit has PrivateHome = true, so that explains what you are seeing. You'll likely have to override the unit for your deployment or keep it in /etc.
