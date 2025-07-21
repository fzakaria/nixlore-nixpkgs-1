From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Mon, 21 Jul 2025 08:51:27 +0000
Message-ID: <422479.rc2218557882@nixpkgs.nixlore.dev>
In-Reply-To: <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2218557882
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  postInstall = ''
> +    cp -r codes $out/custom_components/miraie/
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Not going to block the PR for this, but we usually try to get rid of `with lib;` here.
There are contributors working onto removing all of them, it would be nice to respect their work and avoid giving them too much work.

```suggestion
  meta = {
```
