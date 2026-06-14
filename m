From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 22:45:49 +0000
Message-ID: <400845.rc3410381205@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.923421ea3f8f@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.923421ea3f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410381205
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
> @@ -204,38 +297,148 @@ in
> [...]
> +                )
> +            )
> +            pprint(result)
> +            t.assertTrue(result["FederationOK"])
> +            t.assertTrue(result["ConnectionReports"][f"192.168.1.{n}:8448"]["Checks"]["AllChecksOK"])
> +            t.assertEqual(f"{domain}:8448", result["WellKnownResult"][f"192.168.1.{n}:443"]["m.server"])
> +
> +            metrics = client.succeed("curl --unix-socket /run/rust-federation-tester/rust-federation-tester.sock http://localhost:8080/metrics --fail")

The `/metrics` endpoint may return stale data for up to 30 seconds.

See https://github.com/MTRNord/rust-federation-tester/blob/v0.5.0/crates/server/src/stats/mod.rs#L536-L557

The following does successfully work around the stale data, but that specific section of code should be refactored to bundle the requests (and thus the wait).  
```suggestion
            # /metrics are cached for up to 30 seconds
            client.sleep(30)
            metrics = client.succeed("curl --unix-socket /run/rust-federation-tester/rust-federation-tester.sock http://localhost:8080/metrics --fail")
```
