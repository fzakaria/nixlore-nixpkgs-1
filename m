From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 05:11:18 +0000
Message-ID: <346463.rc1791202236@nixpkgs.nixlore.dev>
In-Reply-To: <346463.r2353384650@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.r2353384650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1791202236
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write3/package.nix b/pkgs/by-name/st/styluslabs-write3/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://styluslabs.com/";
> +    description = "Cross-platform (Windows, Mac, Linux, iOS, Android) application for handwritten notes.";
> +    license = lib.licenses.agpl3Only;
> +    # maintainers = with lib.maintainers; [ lukts30 ];
> +    platforms = lib.platforms.linux;

Platforms should state platform support of the package, whether the drv works for that platform or not is a matter of brokenness. 

```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
    broken = !stdenv.isLinux;
```
