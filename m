From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Sun, 14 Jan 2024 20:42:16 +0000
Message-ID: <281001.rc1451799935@nixpkgs.nixlore.dev>
In-Reply-To: <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1451799935
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -473,6 +468,17 @@ in
>          description = "Programs available for use by the vnd.dovecot.pipe extension";
>          type = types.listOf types.path;
>        };
> +
> +      extraPluginSettings = mkOption {
> +        type = types.attrsOf types.anything;

```suggestion
        type = types.attrsOf types.str;
```

Right now, this will only work for values that can be interpolated, so strings and attrsets with toString/outPath. Not sure if `str` covers those.
