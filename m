From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo-party: init at 1.4.5
Date: Mon, 30 Sep 2024 22:41:32 +0000
Message-ID: <345189.rc1781860592@nixpkgs.nixlore.dev>
In-Reply-To: <345189.patch.6068907aa3ee@nixpkgs.nixlore.dev>
References: <345189@nixpkgs.nixlore.dev> <345189.patch.6068907aa3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345189#discussion_r1781860592
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp -r opt/mihomo-party usr/share $out
> +    substituteInPlace $out/share/applications/mihomo-party.desktop \
> +      --replace "/opt/mihomo-party/mihomo-party" "mihomo-party"

```suggestion
      --replace-fail "/opt/mihomo-party/mihomo-party" "mihomo-party"
```
