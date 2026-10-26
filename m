From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 07:06:20 +0000
Message-ID: <363992.rc4374722664@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4374722664
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontFixup = true;
> +  });
> +in
> +(buildMozillaMach {

blocking: this exposes the unwrapped browser directly as `pkgs.zen-browser`. evaluating `nixosTests.zen-browser.drvPath` fails with `function 'anonymous lambda' aclled with unexpected argument 'cfg'`, because the nixos firefox module expects the configuration interface provided by `wrapFirefox`.

can we expose this derivation as zen-browser-unwrapped and define the wrapped package separately?

the way i did it in my pr #578360 is;

```nix
zen-browser = wrapFirefox zen-browser-unwrapped {
  pname = "zen-browser";
  hasMozSystemDirPatch = true;
};
```

please also set `meta.mainProgram = "zen"` on the unwrapped package. right now, executable discovery falls back to `bin/zen-browser-unwrapped` which does not match the binary.
