From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebpf-exporter: init at 2.4.2 and add module
Date: Fri, 18 Apr 2025 10:35:18 +0000
Message-ID: <301253.rc2050468411@nixpkgs.nixlore.dev>
In-Reply-To: <301253.patch.61c3f916a719@nixpkgs.nixlore.dev>
References: <301253@nixpkgs.nixlore.dev> <301253.patch.61c3f916a719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301253#discussion_r2050468411
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/examples
> +    mv examples/*.o examples/*.yaml $out/examples
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests.prometheus-exporters) ebpf; };
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/371862.

We're removing it. However, I still see https://github.com/NixOS/nixpkgs/pull/373548. So it's up to you.
