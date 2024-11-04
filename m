From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 22:26:05 +0000
Message-ID: <353697.rc1828473743@nixpkgs.nixlore.dev>
In-Reply-To: <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev> <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#discussion_r1828473743
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-compliance-hook/setup-hook.sh b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
> @@ -0,0 +1,71 @@
> [...]
> +  for license in $(@jq@ -r '.includeLicenses | keys[]' $NIX_ATTRS_JSON_FILE); do
> +    licenseData=$(@jq@ ".includeLicenses[\"$license\"]" $NIX_ATTRS_JSON_FILE)
> +    # If we're a string, look for a file
> +    if @jq@ -r 'type' <<< $licenseData | grep -q string; then
> +      echo "DEBUG 2: $license"
> +      licenseFile=$(@jq@ -r ".includeLicenses[\"$license\"]" $NIX_ATTRS_JSON_FILE)
> +      # Check that the file exists
> +      if [ ! -f $licenseFile ]; then

```suggestion
      if [ ! -f "$licenseFile" ]; then
```
