From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-report-converter: init at 0.6.5
Date: Sun, 31 Dec 2023 23:18:08 +0000
Message-ID: <277524.rc1438938572@nixpkgs.nixlore.dev>
In-Reply-To: <277524.patch.f01c62a9206f@nixpkgs.nixlore.dev>
References: <277524@nixpkgs.nixlore.dev> <277524.patch.f01c62a9206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277524#discussion_r1438938572
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  passthru.tests = {
> +    simple = pkgs.runCommand "${pname}-test" { } ''
> +      ${pkgs.dmarc-report-converter}/bin/dmarc-report-converter -h > $out
> +    '';
> +  };

```suggestion
  passthru.tests = {
    simple = runCommand "${pname}-test" { } ''
      ${dmarc-report-converter}/bin/dmarc-report-converter -h > $out
    '';
  };
```
as described above
