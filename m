From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 22:22:19 +0000
Message-ID: <353697.rc1828470588@nixpkgs.nixlore.dev>
In-Reply-To: <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev> <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#discussion_r1828470588
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-compliance-hook/setup-hook.sh b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # Make license directory
> +  mkdir -p $out/share/doc/licenses
> +
> +  ls -la .
> +
> +  # Iterate over includeLicenses keys
> +  for license in $(@jq@ -r '.includeLicenses | keys[]' $NIX_ATTRS_JSON_FILE); do

```suggestion
  for license in $(@jq@ -r '.includeLicenses | keys[] | @sh "\(.)"' $NIX_ATTRS_JSON_FILE); do
```

If `$()` does de-escaping, otherwise maybe `IFS=` could do the trick
