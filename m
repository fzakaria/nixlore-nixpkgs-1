From: "cipherboy" <cipherboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 25 Apr 2025 17:29:34 +0000
Message-ID: <394995.rc2060634509@nixpkgs.nixlore.dev>
In-Reply-To: <394995.rc2060163235@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.rc2060163235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2060634509
X-GitHub-Login: cipherboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
> @@ -0,0 +1,108 @@
> [...]
> +          };
> +
> +          cluster_addr = "https://127.0.0.1:8201";
> +          api_addr = "https://${domain}:8200";
> +
> +          storage.raft = {
> +            path = "/var/lib/openbao";
> +            node_id = config.networking.hostName;

Ah, I see, it isn't documented in https://openbao.org/docs/configuration/storage/raft/#raft-parameters 

The actual auto-generation fact is mentioned here: https://openbao.org/docs/concepts/integrated-storage/#manual-recovery-using-peersjson

> This can be found in the config file, or inside the node-id file in the server's data directory if it was auto-generated.

With code here: https://github.com/openbao/openbao/blob/cca78aa93bccd53da42c1c1edb024cf95f356864/physical/raft/raft.go#L342-L382

I'll open a PR to update the first link to include that fact.
