From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sat, 07 Jun 2025 10:16:21 +0000
Message-ID: <411635.rc2133716023@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.01971a632323@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.01971a632323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2133716023
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sharkey.nix b/nixos/tests/web-apps/sharkey.nix
> @@ -0,0 +1,53 @@
> [...]
> +      json_body = '${createIndexPayload}'
> +      create_index_result = json.loads(machine.succeed(f"curl -s -X POST 'http://localhost:7700/keys' -H 'Content-Type: application/json' -H 'Authorization: Bearer ${meilisearchKey}' --data-binary '{json_body}'"))
> +      machine.succeed(f"mkdir /run/sharkey; echo 'MK_CONFIG_MEILISEARCH_APIKEY={create_index_result["key"]}' > /run/sharkey/environment")
> +
> +      machine.systemctl("restart sharkey")
> +      machine.wait_for_open_port(3000)
> +
> +      machine.succeed("curl --fail http://localhost:3000")

The test looks good, you could use `subtest`s (e.g., `with subtest("Setting up meilisearch apikey"):` and `with subtest("Testing sharkey reachable"):`) to add in-line documentation for it, but that is not really important.
