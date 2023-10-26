From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goss: init
Date: Thu, 26 Oct 2023 18:23:26 +0000
Message-ID: <263335.rc1373589508@nixpkgs.nixlore.dev>
In-Reply-To: <263335.patch.1efdbc2febf3@nixpkgs.nixlore.dev>
References: <263335@nixpkgs.nixlore.dev> <263335.patch.1efdbc2febf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263335#discussion_r1373589508
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/goss.nix b/nixos/tests/goss.nix
> @@ -0,0 +1,79 @@
> [...]
> +    machine.wait_for_open_port(8080)
> +
> +    with subtest("returns health status"):
> +      result = json.loads(machine.succeed("curl -sS http://localhost:8080/healthz"))
> +
> +      assert len(result["results"]) == 10, ".results should be an array of 10 items"
> +      assert result["summary"]["failed-count"] == 0, ".summary.failed-count should be zero"
> +      assert result["summary"]["test-count"] == 10, ".summary.test-count should be 10"

```suggestion
      assert len(result["results"]) == 10, f".results should be an array of 10 items, was {result['results']!r}"
      assert result["summary"]["failed-count"] == 0, f".summary.failed-count should be zero, was {result['summary']['failed-count']}"
      assert result["summary"]["test-count"] == 10, f".summary.test-count should be 10, was {result['summary']['test-count']}"
```
