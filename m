From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.5 -> 0.12.8
Date: Thu, 06 Mar 2025 17:59:42 +0000
Message-ID: <386321.rc1983825689@nixpkgs.nixlore.dev>
In-Reply-To: <386321.patch.b4adb3da9bc4@nixpkgs.nixlore.dev>
References: <386321@nixpkgs.nixlore.dev> <386321.patch.b4adb3da9bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386321#discussion_r1983825689
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
> @@ -8,12 +8,20 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/com-lihaoyi/mill/releases/download/${finalAttrs.version}/${finalAttrs.version}-assembly";
> -    hash = "sha256-DHslQS/uzwbZVdATQY3pqQgM51W+26x2AckQnDPVoFc=";
> -  };
> +  src =
> +    let
> +      millUrl =
> +        if lib.versionOlder finalAttrs.version "0.12.5" then

```suggestion
        if lib.versionOlder finalAttrs.version "0.12.6" then
```
Though I don't really think this is a good solution.
It would be better if the mill override in vyxal specified the old version and the old source link, in my opinion.
