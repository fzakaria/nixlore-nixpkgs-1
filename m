From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-in-blackbox: init at 0.1.1
Date: Fri, 15 Dec 2023 12:15:24 +0000
Message-ID: <268752.rc1427911339@nixpkgs.nixlore.dev>
In-Reply-To: <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
References: <268752@nixpkgs.nixlore.dev> <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268752#discussion_r1427911339
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix b/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  patches = [ ./paths.patch ];
> +
> +  buildInputs = [
> +    gnome.nautilus-python
> +    python3.pkgs.pygobject3
> +  ];
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall

```
always preserve pre/post phase hooks when overriding a phase
