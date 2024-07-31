From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Wed, 31 Jul 2024 12:29:18 +0000
Message-ID: <310201.rc1698427092@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1698427092
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,82 @@
> [...]
> +    # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
> +    version_tag = "20012000";
> +
> +    # Copying config and adding version tag before first use to avoid permission
> +    # issues if zap tries to copy config on it's own.
> +    installPhase = ''
> +      mkdir -p $out/{bin,share}
> +      cp -pR . "$out/share/${pname}/"

Not related to adding darwin support, yet worth mentioning, should another modernizing PR follow.
For details see #277994.
```suggestion
      cp -pR . "$out/share/zap/"
```
