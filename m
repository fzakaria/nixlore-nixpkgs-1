From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: Fix program name in help text
Date: Wed, 14 Aug 2024 19:52:11 +0000
Message-ID: <334657.rc1717476664@nixpkgs.nixlore.dev>
In-Reply-To: <334657.patch.12b70760b708@nixpkgs.nixlore.dev>
References: <334657@nixpkgs.nixlore.dev> <334657.patch.12b70760b708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334657#discussion_r1717476664
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-sign/package.nix b/pkgs/by-name/pd/pdf-sign/package.nix
> @@ -38,8 +38,11 @@ stdenv.mkDerivation {
> [...]
>      for exe in "pdf-sign" "pdf-create-empty" "pdf-from-text"; do
> -      install -Dm755 $exe -t $out/bin
> -      wrapProgram $out/bin/$exe --prefix PATH : ${binPath}
> +      # Install wrapped programs into $out/lib so that they are not renamed.
> +      # Renaming them, like wrapProgram does, would produce the wrong output
> +      # from `--help`.
> +      install -Dm755 $exe -t $out/lib
> +      makeBinaryWrapper $out/lib/$exe $out/bin/$exe --prefix PATH : ${binPath}

```suggestion
      makeWrapper $out/lib/$exe $out/bin/$exe --prefix PATH : ${binPath}
```
