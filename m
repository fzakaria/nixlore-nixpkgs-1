From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:15:59 +0000
Message-ID: <390723.rc1999371136@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999371136
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +            "0q193h6w193qrbbqscvshs66diykg71s4mpfn8xv88z0c3jicf2j"
> +          else if name == "rchive" && platform == "ARM64" then
> +            "08bpgyg925w1gdgf665qi6xi76gwr98zpq1wpg6mn6alyhsxzvar"
> +          else if name == "transmute" && platform == "ARM64" then
> +            "0xqs1w6k0rqfrxl5fj0yxdnyrlfgryijvvnjiq0np8rc22y0cir3"
> +          else
> +            throw "Unsupported System";
> +      };

I think it would be nice to regroup this in a set to simplify the maintenance:
```nix
sources = {
  "xtract-silicon" = ...;
  "rchive-silicon" = ...;
  ...
};
```
Use access it directly with `"${name}-{platform}"` (or using `hasAttr`).
