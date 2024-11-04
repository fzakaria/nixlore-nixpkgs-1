From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 22:21:03 +0000
Message-ID: <353697.rc1828469542@nixpkgs.nixlore.dev>
In-Reply-To: <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev> <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#discussion_r1828469542
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-compliance-hook/setup-hook.sh b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
> @@ -0,0 +1,71 @@
> [...]
> +  fi
> +  if [ $(@jq@ -r 'type' <<< $includeLicenses) != "object" ]; then
> +    echo "license-compliance-hook: includeLicenses wrong type in derivation (expected AttrSet)" >&2
> +    exit 1
> +  fi
> +
> +  # Make license directory
> +  mkdir -p $out/share/doc/licenses

```suggestion
  mkdir -p $out/share/"$pname"/doc/licenses
```

or

```suggestion
  mkdir -p $out/share/doc/licenses/"$pname"
```


Otherwise any FHS would be screaming with collision warnings. `$pname` may not even be the best choice for this
