From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Sat, 09 Mar 2024 17:39:56 +0000
Message-ID: <289642.rc1518631946@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1518631946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  postInstall = ''
> +    # Remove clickable metadata & helpers from out
> +    rm $out/{manifest.json,share/push*}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Messaging app for Ubuntu Touch, powered by Delta Chat core";

```suggestion
    changelog = "https://codeberg.org/lk108/deltatouch/src/commit/${src.rev}/CHANGELOG";
    description = "Messaging app for Ubuntu Touch, powered by Delta Chat core";
```
I know it's the official description but I'm not sure mentioning Ubuntu Touch makes sense in Nixpkgs.
