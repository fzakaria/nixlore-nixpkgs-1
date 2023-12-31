From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:10:35 +0000
Message-ID: <276997.rc1438865979@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438865979
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +            --replace /usr/bin/awk ${gawk}/bin/awk
> +  '';
> +
> +    desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      desktopName = "Maltego";
> +      exec = pname;

```suggestion
      exec = finalAttrs.meta.mainProgram;
```
pname is fine everywhere you are refering to a name but you should use mainProgram if you are referring to the binary, this also has nicer semantics if someone overrides the pname attribute for whatever reason.
