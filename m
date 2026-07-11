From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sat, 11 Jul 2026 18:22:57 +0000
Message-ID: <400845.rc3564783162@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.923421ea3f8f@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.923421ea3f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3564783162
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
> @@ -168,74 +245,187 @@ in
> [...]
> +            )
> +            pprint(result)
> +            t.assertTrue(result["FederationOK"])
> +            t.assertTrue(result["ConnectionReports"][f"192.168.1.{n}:8448"]["Checks"]["AllChecksOK"])
> +            t.assertEqual(f"{domain}:8448", result["WellKnownResult"][f"192.168.1.{n}:443"]["m.server"])
> +
> +            # /metrics are cached for up to 30 seconds
> +            client.sleep(30)

If you move this sleep out of the loop you save one of the two 30 seconds waits:


```suggestion
        # /metrics are cached for up to 30 seconds
        client.sleep(30)
        for domain in ["hs2.test", "hs1.test"]:
```
