From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 22:26:42 +0000
Message-ID: <353697.rc1828474290@nixpkgs.nixlore.dev>
In-Reply-To: <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev> <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#discussion_r1828474290
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-compliance-hook/setup-hook.sh b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
> @@ -0,0 +1,71 @@
> [...]
> +      fi
> +      # Check that the license is not already in the licenses directory
> +      if [ -f $out/share/doc/licenses/$license ]; then
> +        echo "license-compliance-hook: $license already exists in licenses directory" >&2
> +        exit 1
> +      fi
> +      # Copy the license
> +      cp $licenseFile $out/share/doc/licenses/$license

```suggestion
      cp "$licenseFile" $out/share/doc/"$pname"/licenses/"$license"
```
