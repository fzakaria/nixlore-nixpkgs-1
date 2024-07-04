From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dictd: treat SIGTERM exit status as success
Date: Thu, 04 Jul 2024 17:47:18 +0000
Message-ID: <323020.c2209400898@nixpkgs.nixlore.dev>
In-Reply-To: <323020@nixpkgs.nixlore.dev>
References: <323020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323020#issuecomment-2209400898
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais: Here's some prior art from nixpkgs:

> $ git grep SuccessExitStatus
nixos/modules/programs/ssh.nix:            SuccessExitStatus = "0 2";
nixos/modules/security/acme/default.nix:          # Exit 10 so that users can potentially amend SuccessExitStatus to ignore this error.
nixos/modules/services/backup/tsm.nix:        SuccessExitStatus = "4 8";
nixos/modules/services/databases/cassandra.nix:        SuccessExitStatus = 143;
nixos/modules/services/home-automation/home-assistant.nix:        SuccessExitStatus = "100";
nixos/modules/services/misc/apache-kafka.nix:        SuccessExitStatus = "0 143";
nixos/modules/services/misc/jellyfin.nix:        SuccessExitStatus = ["0" "143"];
nixos/modules/services/networking/haproxy.nix:        SuccessExitStatus = "143";
nixos/modules/services/networking/monero.nix:        SuccessExitStatus = [ 0 1 ];
nixos/modules/services/networking/syncthing.nix:          SuccessExitStatus = "3 4";
nixos/modules/services/security/clamav.nix:        SuccessExitStatus = "1"; # if databases are up to date
nixos/modules/services/security/haveged.nix:        SuccessExitStatus = "137 143";
nixos/modules/system/boot/grow-partition.nix:        SuccessExitStatus = "0 1";
nixos/modules/system/boot/kernel.nix:                SuccessExitStatus = "0 1";
nixos/modules/tasks/cpu-freq.nix:          SuccessExitStatus = "0 237";
nixos/modules/virtualisation/nixos-containers.nix:    SuccessExitStatus = "133";

Here's the glibc info on SIGTERM: https://www.gnu.org/software/libc/manual/html_node/Termination-Signals.html#index-SIGTERM. It seems reasonable to exit with status 0 when receiving it.
