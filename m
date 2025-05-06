From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 06 May 2025 18:20:14 +0000
Message-ID: <384691.rc2076026697@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc2072503032@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc2072503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2076026697
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -146,8 +146,7 @@ let
>            (lib.cmakeBool "ice" iceSupport)
>          ]
>          ++ lib.optionals iceSupport [
> -          "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
> -          "-D CMAKE_PREFIX_PATH=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"

Very strange, when I check this in `nix repl`, I see this output:

```nix
❯ NIXPKGS_ALLOW_BROKEN=1 nix repl .
nix-repl> zeroc-ice
«derivation /nix/store/cf8dmy8ns4xmmbjc2f5nf2brniyl8djk-zeroc-ice-3.7.10.drv»

nix-repl> lib.getDev zeroc-ice
«derivation /nix/store/cf8dmy8ns4xmmbjc2f5nf2brniyl8djk-zeroc-ice-3.7.10.drv»

nix-repl> lib.getLib zeroc-ice 
«derivation /nix/store/cf8dmy8ns4xmmbjc2f5nf2brniyl8djk-zeroc-ice-3.7.10.drv»

nix-repl> "${lib.getLib zeroc-ice}"  
"/nix/store/91x5bar72f7h1zpf8fn4b70j4yh65vkr-zeroc-ice-3.7.10"

nix-repl> "${lib.getDev zeroc-ice}" 
"/nix/store/alc6vhk36yj9vkq5wmnn1p7imdx2sy1m-zeroc-ice-3.7.10-dev"

nix-repl> "${zeroc-ice}"            
"/nix/store/91x5bar72f7h1zpf8fn4b70j4yh65vkr-zeroc-ice-3.7.10"
```

That is quite confusing to me, as I see the same derivation from both `getLib` and `getDev`, yet stringifying them yields different paths. It may be that the unstringified output has confused me? 🤷

I have undone removing the second path from `Ice_HOME`.
