From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 19:14:37 +0000
Message-ID: <317741.rc1630093620@nixpkgs.nixlore.dev>
In-Reply-To: <317741.rc1630033500@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev> <317741.rc1630033500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#discussion_r1630093620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    patchelf \
> +      --set-rpath "${lib.makeLibraryPath [ (lib.getLib systemd) ]}:$(patchelf --print-rpath $out/bin/alloy)" \
> +      $out/bin/alloy
> +  '';
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) grafana-alloy;

erf, thanks! Dropped.
