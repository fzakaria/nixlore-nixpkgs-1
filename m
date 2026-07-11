From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sat, 11 Jul 2026 19:34:24 +0000
Message-ID: <400845.rc3564889293@nixpkgs.nixlore.dev>
In-Reply-To: <400845.rc3564783162@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.rc3564783162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3564889293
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

```diff
diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
index 447eb0bb06ab..480f5f542c38 100644
--- a/nixos/tests/matrix/synapse.nix
+++ b/nixos/tests/matrix/synapse.nix
@@ -379,8 +379,6 @@ in
             "hs2.test": "d3d88c2033c03b74ec1e086e15c0251514de060de5e51cb381e896f892a5b0cd",
         }
 
-        # /metrics are cached for up to 30 seconds
-        client.sleep(30)
         for n, domain in enumerate(["hs2.test", "hs1.test"], start=3):
             result = json.loads(
                 client.succeed(
@@ -392,6 +390,9 @@ in
             t.assertTrue(result["ConnectionReports"][f"192.168.1.{n}:8448"]["Checks"]["AllChecksOK"])
             t.assertEqual(f"{domain}:8448", result["WellKnownResult"][f"192.168.1.{n}:443"]["m.server"])
 
+        # /metrics are cached for up to 30 seconds
+        client.sleep(30)
+        for domain in ["hs2.test", "hs1.test"]:
             metrics = client.succeed("curl --unix-socket /run/rust-federation-tester/rust-federation-tester.sock http://localhost:8080/metrics --fail")
             t.assertRegex(
                 metrics,

```
