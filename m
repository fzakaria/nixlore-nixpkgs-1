From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 18:07:06 +0000
Message-ID: <420043.rc2250079565@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250079565
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,16 +4,260 @@
> [...]
> +    nullOr (oneOf [
> +      bool
> +      nonEmptyStr
> +      path
> +      int
> +    ]);
> +
> +  plugin_conf = lib.types.submodule {

Naming is inconsistent and [should follow snakeCase](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax) 

Also, this should probably be named something like the following to be a little more consistent with the rest of Nixpkgs:

```suggestion
  pluginOptions = lib.types.submodule {
```
