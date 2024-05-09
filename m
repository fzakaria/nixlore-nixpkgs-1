From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Thu, 09 May 2024 23:31:56 +0000
Message-ID: <310138.rc1596097097@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1596097097
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cp -Tr usr/lib/ultraleap-hand-tracking-service/cmake $dev/lib/cmake
> +
> +    substituteInPlace $out/lib/systemd/system/ultraleap-hand-tracking-service.service \
> +      --replace-fail "/usr/bin/leapd" "$out/bin/leapd"
> +
> +    substituteAllInPlace $dev/lib/cmake/LeapCTargets.cmake
> +    substituteAllInPlace $dev/lib/cmake/LeapCTargets-release.cmake
> +    substituteAllInPlace $dev/lib/cmake/LeapSDK/leapsdk-config.cmake

maybe these should be `substituteInPlace <file> --subst-var "out" --subst-var "dev"`.

See https://github.com/NixOS/nixpkgs/issues/237216
