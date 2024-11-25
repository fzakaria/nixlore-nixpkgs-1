From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factoriolab: init at 3.8.1
Date: Mon, 25 Nov 2024 12:41:26 +0000
Message-ID: <358014.rc1856551211@nixpkgs.nixlore.dev>
In-Reply-To: <358014.patch.307abfc3d8e2@nixpkgs.nixlore.dev>
References: <358014@nixpkgs.nixlore.dev> <358014.patch.307abfc3d8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358014#discussion_r1856551211
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    cp -r dist/browser $out/share/factoriolab
> +
> +    runHook postInstall
> +  '';
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

FWIW, that can be compacted down to

```suggestion

  passthru.updateScript = nix-update-script { };
```

(To be clear, you don't *have to* do so, I just felt the observation may be helpful.)
