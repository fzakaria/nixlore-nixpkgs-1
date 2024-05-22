From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Wed, 22 May 2024 04:58:37 +0000
Message-ID: <304721.rc1609259442@nixpkgs.nixlore.dev>
In-Reply-To: <304721.rc1608853035@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.rc1608853035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1609259442
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    cp lldap-cli $out/bin
> +    chmod +x $out/bin/lldap-cli
> +
> +    substituteInPlace $out/bin/lldap-cli --replace "curl" "${curl}/bin/curl"
> +    substituteInPlace $out/bin/lldap-cli --replace "jq" "${jq}/bin/jq"
> +    substituteInPlace $out/bin/lldap-cli --replace "column" "${util-linux}/bin/column"
> +    substituteInPlace $out/bin/lldap-cli --replace "lldap_set_password" "${lldap}/bin/lldap_set_password"

I took "inspiration" from the [manual](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper). Specifically:

> Be advised that paths often should be patched in directly (via string replacements or in `configurePhase`).

That being said, I [just realized](https://nixos.org/manual/nixpkgs/stable/#fun-substitute) I can pass multiple `--replace` arguments to `substituteInPlace`. What do you think of:

```bash
substituteInPlace $out/bin/lldap-cli \
    --replace "curl" "${curl}/bin/curl" \
    --replace "jq" "${jq}/bin/jq" \
    --replace "column" "${util-linux}/bin/column" \
    --replace "lldap_set_password" "${lldap}/bin/lldap_set_password"
```
