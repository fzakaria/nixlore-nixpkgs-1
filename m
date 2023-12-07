From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Thu, 07 Dec 2023 04:42:29 +0000
Message-ID: <266102.rc1418336087@nixpkgs.nixlore.dev>
In-Reply-To: <266102.patch.a5d50308633d@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.patch.a5d50308633d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1418336087
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    patchShebangs $out/bin/wifi-qr
> +    wrapProgram $out/bin/wifi-qr --suffix PATH : "$wrapperPath"
> +
> +    runHook postFixup
> +  '';

Consider using `patsh` instead.

```suggestion
  postInstall = ''
    patsh -f $out/bin/wifi-qr -s ${builtins.storeDir}
  '';
```

The inputs must be added to `buildInputs`
