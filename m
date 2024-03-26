From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Tue, 26 Mar 2024 02:13:35 +0000
Message-ID: <298042.rc1538499998@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1538499998
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -0,0 +1,218 @@
> [...]
> +  installCheckPhase = ''
> +    # Bypass upstream wrapper which suppresses errors
> +    $out/opt/brave.com/brave/brave --version
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```


https://github.com/NixOS/rfcs/pull/120

Especially this  comment:

https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
https://github.com/NixOS/nixpkgs/issues/208242
