From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableNg causes git warning with sudo nixos-rebuild switch as root
Date: Sun, 07 Jul 2024 19:28:18 +0000
Message-ID: <325154.c2212545941@nixpkgs.nixlore.dev>
In-Reply-To: <325154@nixpkgs.nixlore.dev>
References: <325154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325154#issuecomment-2212545941
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess first thought is that the switch-to-configuration program, regardless of if you're using the new implementation or not, is only responsible for the last parts of the output above. The git errors look like errors happening during the build of your config's `config.system.build.toplevel`. I can't see anything here that would cause a difference based on switch-to-configuration implementation. Have you tried using the `--use-remote-sudo` when calling nixos-rebuild instead of calling with sudo?
