From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 07:03:35 +0000
Message-ID: <307833.rc1585953540@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585953540
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open standard for representing rich material and look-development content in computer graphics.";
> +    homepage = "https://materialx.org";
> +    maintainers = [ maintainers.gador ];
> +    platforms = platforms.unix;
> +    license = licenses.mpl20;

There seems to be a preference to avoid use of `with lib;` with `meta` (see #208242 for details) and removing indefinite articles from the `description`.
```suggestion
  meta = {
    description = "Open standard for representing rich material and look-development content in computer graphics.";
    homepage = "https://materialx.org";
    maintainers = [ lib.maintainers.gador ];
    platforms = lib.platforms.unix;
    license = lib.licenses.mpl20;
```
