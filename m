From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ccextractor: 0.93 -> 0.94-unstable-2024-08-12
Date: Sat, 10 Aug 2024 01:34:28 +0000
Message-ID: <331615.rc1712462349@nixpkgs.nixlore.dev>
In-Reply-To: <331615.rc1712453878@nixpkgs.nixlore.dev>
References: <331615@nixpkgs.nixlore.dev> <331615.rc1712453878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331615#discussion_r1712462349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
> @@ -2,85 +2,155 @@
> [...]
> +      --replace-fail 'getenv("TESSDATA_PREFIX")' '"${tesseract}/share"'
>    '';
> 
> -  meta = with lib; {
> -    homepage = "https://www.ccextractor.org";
> +  meta = {
> +    homepage = "https://www.ccextractor.org/";
> +    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/docs/CHANGES.TXT";

Since the changelog depends on the version, there’s no way to make this a direct link. To quote the Nixpkgs manual:

> A link or a list of links to the location of Changelog for a package. A link may use expansion to refer to the correct changelog version. Example: `"https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}"`
