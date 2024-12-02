From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Mon, 02 Dec 2024 13:58:13 +0000
Message-ID: <323382.rc1865898888@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.8afcd39eb94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1865898888
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  );
> +
> +  qtWrapperArgs = lib.optionals archiveSupport [ ''--prefix PATH : ${lib.makeBinPath [ p7zip ]}'' ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/kcc-c2e --prefix PATH : ${lib.makeBinPath [ p7zip ]}
> +  '';
> +

As I was testing things out, I realized that it is possible to do a version check. I found out that `versionCheckHook` is preferred for this over the `passthru`. The hook is documented [here](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md).

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/kcc-c2e";
```

This will verify the version number found in the `--help` flag.
