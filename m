From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl5750dw: init at 3.5.1-1
Date: Mon, 28 Oct 2024 01:25:50 +0000
Message-ID: <277781.rc1818263198@nixpkgs.nixlore.dev>
In-Reply-To: <277781.patch.bf6e2e97239b@nixpkgs.nixlore.dev>
References: <277781@nixpkgs.nixlore.dev> <277781.patch.bf6e2e97239b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277781#discussion_r1818263198
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl5750dw/package.nix b/pkgs/by-name/mf/mfcl5750dw/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      $out/opt/brother/Printers/MFCL5750DW/cupswrapper/lpdwrapper \
> +      $out/lib/cups/filter/brother_lpdwrapper_MFCL5750DW
> +      ln -s \
> +      $out/opt/brother/Printers/MFCL5750DW/cupswrapper/brother-MFCL5750DW-cups-en.ppd \
> +      $out/share/cups/model/
> +      runHook postInstall
> +    '';
> +  meta = with lib; {

`meta = with lib; {` is now considered an anti-pattern.

```suggestion
  meta = {
```
