From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Tue, 31 Dec 2024 14:01:16 +0000
Message-ID: <367757.rc1900127177@nixpkgs.nixlore.dev>
In-Reply-To: <367757.patch.603733851b49@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.patch.603733851b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1900127177
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -17,7 +17,7 @@ let
>    offloadCfg = pCfg.offload;
>    reverseSyncCfg = pCfg.reverseSync;
>    primeEnabled = syncCfg.enable || reverseSyncCfg.enable || offloadCfg.enable;
> -  busIDType = lib.types.strMatching "([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?";
> +  busIDType = lib.types.strMatching "([[:print:]]+[\\:\\@][0-9]{1,3}\\:[0-9]{1,2}\\:[0-9])?";

not a valid regex
```
nix-repl> "([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?"
"([[:print:]]+[:@][0-9]{1,3}:[0-9]{1,2}:[0-9])?"

nix-repl> "([[:print:]]+[\\:\\@][0-9]{1,3}\\:[0-9]{1,2}\\:[0-9])?"
"([[:print:]]+[\\:\\@][0-9]{1,3}\\:[0-9]{1,2}\\:[0-9])?"

nix-repl> builtins.match "([[:print:]]+[\\:\\@][0-9]{1,3}\\:[0-9]{1,2}\\:[0-9])?" ""
error:
       … while calling the 'match' builtin
         at «string»:1:1:
            1| builtins.match "([[:print:]]+[\\:\\@][0-9]{1,3}\\:[0-9]{1,2}\\:[0-9])?" ""
             | ^

       error: invalid regular expression '([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?'
```
