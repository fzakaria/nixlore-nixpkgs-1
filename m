From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 18:45:59 +0000
Message-ID: <317741.rc1630044215@nixpkgs.nixlore.dev>
In-Reply-To: <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev> <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#discussion_r1630044215
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      $out/bin/alloy
> +  '';
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) grafana-alloy;
> +      version = testers.testVersion {
> +        inherit version;

```suggestion
        version = "v${version}";
```

Test fail with `Version string '1.1.1' not found!` otherwise.
