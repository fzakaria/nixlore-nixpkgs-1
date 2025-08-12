From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Tue, 12 Aug 2025 23:15:28 +0000
Message-ID: <399463.rc2271544985@nixpkgs.nixlore.dev>
In-Reply-To: <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2271544985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +          ++ (lib.optionals ovsSupport [ openvswitch ])
> +          ++ (lib.optionals varnishSupport [ varnish ])
> +          ++ (lib.optionals postfixSupport [ postfix ])
> +          ++ (lib.optionals megaraidSupport [
> +            megacli
> +            storcli
> +          ])
> +          ++ (lib.optionals ntpdSupport [ ntp ])

```suggestion
          ])
          ++ lib.optional ovsSupport openvswitch
          ++ lib.optional varnishSupport varnish
          ++ lib.optional postfixSupport postfix
          ++ lib.optionals megaraidSupport [
            megacli
            storcli
          ]
          ++ lib.optional ntpdSupport ntp
```
we can minify this a bit
