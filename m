From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 25 Apr 2025 14:45:07 +0000
Message-ID: <394995.rc2060384178@nixpkgs.nixlore.dev>
In-Reply-To: <394995.rc2060163235@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.rc2060163235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2060384178
X-GitHub-Login: Kranzes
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

I don't think we should set a default when there's many other storage backends. I think users should make a choice first.
