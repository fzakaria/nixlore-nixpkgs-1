From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Mon, 07 Jul 2025 19:47:37 +0000
Message-ID: <419588.c3046342468@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#issuecomment-3046342468
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I did some digging into run0, and the the fix you propose is infact correct/sane/dare I say secure. However, I think its not put in the correct place - I feel that we need a `security.run0.enable` option which would then install the systemd-run0 pam service, and provide an interface to fine tune pam settings (say security.run0.pamSettings = {} which gets passed to the pam module)

Please let me know what you think - given the recent sudo+chroot situation I think there will be more interest in run0 as it is the only non-setuid solution.
