From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 22:28:34 +0000
Message-ID: <353697.rc1828476363@nixpkgs.nixlore.dev>
In-Reply-To: <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev> <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#discussion_r1828476363
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-compliance-hook/setup-hook.sh b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
> @@ -0,0 +1,71 @@
> [...]
> +        echo "license-compliance-hook: $license already exists in licenses directory" >&2
> +        exit 1
> +      fi
> +      # Copy the license
> +      cp $licenseFile $out/share/doc/licenses/$license
> +    fi
> +    # If we're an object, look for spdxId
> +    if @jq@ -r 'type' <<< $licenseData | grep -q object; then

```suggestion
    if [ "$(@jq@ -r 'type' <<< "$licenseData")" == "object" ]; then
```
