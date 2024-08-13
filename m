From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hmac-sha2-512 to default Macs for OpenSSH
Date: Tue, 13 Aug 2024 17:51:12 +0000
Message-ID: <330874.c2286802743@nixpkgs.nixlore.dev>
In-Reply-To: <330874@nixpkgs.nixlore.dev>
References: <330874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874#issuecomment-2286802743
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal also actually breaks using nixos as a jenkins slave out of the box without the workaround. In their case, they've disabled all `-etm` MACs because those were the ones that were vulnerable to [terrapin](https://terrapin-attack.com/).

This breaks our use case of directly using the NixOS AMIs and setting them up via an init script because Jenkins can't SSH into the machines at all (to apply the workaround).

Granted, Jenkins ~should probably provide an option to re-enable the `-etm` MACs now that most people have probably patched their SSHDs~ you can actually disable the filter by adding `JAVA_OPTS=-Dcom.trilead.ssh2.jenkins.FilterMacAlgorithms.enabled=false` but I think NixOS is just being overly strict here and none of the other distros seem to be so restrictive in their default configuration.

I guess at the very least, the jenkins slave nixos module should be updated to add back the `-etm` MACs?
