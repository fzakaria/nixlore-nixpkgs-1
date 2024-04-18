From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Thu, 18 Apr 2024 09:31:16 +0000
Message-ID: <303429.rc1570362925@nixpkgs.nixlore.dev>
In-Reply-To: <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev> <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#discussion_r1570362925
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -1,98 +1,137 @@
> [...]
>  {
>    imports = [
> -    (mkRemovedOptionModule [ "services" "aria2" "rpcSecret" ] "Use services.aria2.rpcSecretFile instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "rpcSecret" ] "Use services.aria2.rpcSecretFile instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "extraArguments" ] "Use services.aria2.settings instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "downloadDir" ] "Use services.aria2.settings.dir instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "listenPortRange" ] "Use services.aria2.settings.listen-port instead")
> +    (lib.mkRemovedOptionModule [ "services" "aria2" "rpcListenPort" ] "Use services.aria2.settings.rpc-listen-port instead")

Unless I'm mistaken, we can use `mkRenamedOptionModule` for these, can't we?

```suggestion
    (lib.mkRenamedOptionModule [ "services" "aria2" "downloadDir" ] [ "services" "aria2" "settings" "dir" ] )
    (lib.mkRenamedOptionModule [ "services" "aria2" "listenPortRange" ] [ "services" "aria2" "settings" "listen-port" ])
    (lib.mkRenamedOptionModule [ "services" "aria2" "rpcListenPort" ] [ "services" "aria2" "settings" "rpc-listen-port" ])
```
