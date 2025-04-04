From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-pdf: misc improvements in package, module, vmtest
Date: Fri, 04 Apr 2025 00:15:36 +0000
Message-ID: <387364.rc2027908995@nixpkgs.nixlore.dev>
In-Reply-To: <387364.patch.74838606a066@nixpkgs.nixlore.dev>
References: <387364@nixpkgs.nixlore.dev> <387364.patch.74838606a066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387364#discussion_r2027908995
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cups-pdf.nix b/nixos/tests/cups-pdf.nix
> @@ -1,47 +1,45 @@
> [...]
> +        text = f"test text {name}".upper()
> +        machine.wait_until_succeeds(f"lpstat -v {name}")
> +        machine.succeed(f"su - alice -c 'echo -e \"\n  {text}\" | lp -d {name}'")
> +        # wait until the pdf files are completely produced and readable by alice
> +        machine.wait_until_succeeds(f"su - alice -c 'pdfinfo /var/spool/cups-pdf-{name}/users/alice/*.pdf'")
> +        machine.succeed(f"cp /var/spool/cups-pdf-{name}/users/alice/*.pdf /tmp/{name}.pdf")
> +        machine.copy_from_vm(f"/tmp/{name}.pdf", "")
> +        run(f"${lib.getExe' hostPkgs.imagemagickBig "magick"} -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)

`imageMagickBig.meta.mainProgram` is `"magick"`, so we can use the non-prime `getExe` here:

```suggestion
        run(f"${lib.getExe hostPkgs.imagemagickBig} -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)
```
