From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Sat, 16 Dec 2023 07:28:02 +0000
Message-ID: <274418.c1858749032@nixpkgs.nixlore.dev>
In-Reply-To: <274418@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#issuecomment-1858749032
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should definitely be mentioned in the release notes. Since these are options within a submodule, I think stuff like `mkRemovedOptionModule` might be ineffective.
> 
> I guess it would be possible to add an assertion/warning that there shouldn't be any setting names containing `_`?
> 
> ```nix
> assertions = [
>   {
>     message = "Something something new format....";
>     assertion = let
>       containsUnderscoresRecursive = foldlAttrs (acc: name: value:
>         acc
>         || (match ".*_.*" name != null)
>         || (if isAttrs value then containsUnderscoresRecursive value else false)
>       ) false;
>     in !(containsUnderscoresRecursive cfg.settings);
>   }
> ];
> ```

Sounds good. I've updated the release notes for 24.05 about the breaking changes.

as for the assertions, this should handle if there are options with `_` in them.

But there are more changes to the configuration structure like the `common` section is no longer valid and proxies are configured under `proxies` as a list etc.

I've noticed that frp will ignore incorrect config options when starting. Can we add some kind of warning to show during nixos-rebuild asking to double check the configuration?

edit: the latest release of frp, 0.53.0 also has an option `--strict_config` which will throw error instead of ignoring invalid configuration. can we use it somehow? (once #274266 is merged)
