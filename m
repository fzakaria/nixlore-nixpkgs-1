From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 18:16:09 +0000
Message-ID: <420043.rc2250082025@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250082025
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,16 +4,260 @@
> [...]
> +    );
> +in
>  {
> -  options.security.auditd.enable = lib.mkEnableOption "the Linux Audit daemon";
> +  options.security.auditd = {
> +    enable = lib.mkEnableOption "the Linux Audit daemon";
> +
> +    config = lib.mkOption {

To be more consistent with other [rfc-42 settings](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1): 

```suggestion
    settings = lib.mkOption {
```
