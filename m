From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dtfabric: init at 20230520
Date: Sun, 27 Apr 2025 12:25:32 +0000
Message-ID: <388306.rc2062614435@nixpkgs.nixlore.dev>
In-Reply-To: <388306.patch.84b4273cc88f@nixpkgs.nixlore.dev>
References: <388306@nixpkgs.nixlore.dev> <388306.patch.84b4273cc88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388306#discussion_r2062614435
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  preCheck = ''
> +    patchShebangs run_tests.py
> +  '';
> +
> +  checkPhase = ''
> +    python3 run_tests.py
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} run_tests.py
    runHook postCheck
  '';
```
Please add `runHook` and use `${python.interpreter}` to enable cross-building.
