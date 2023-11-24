From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: add dependencies for its extensions
Date: Fri, 24 Nov 2023 09:58:23 +0000
Message-ID: <266310.c1825419761@nixpkgs.nixlore.dev>
In-Reply-To: <266310@nixpkgs.nixlore.dev>
References: <266310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266310#issuecomment-1825419761
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atry, `waagent` is added to `services.udev.packages` to activate the [udev rules](https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/config/66-azure-storage.rules) that are included with `waagent` package. `waagent` binary is not called by `udev` (at least not in the current version of the rules) so the missing dependencies should not be an issue right now.

Still, I like the idea of declaring the dependencies in one place.
