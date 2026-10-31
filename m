From: "jkasten2" <jkasten2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Sat, 31 Oct 2026 20:24:48 +0000
Message-ID: <307014.c6548695328@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-6548695328
X-GitHub-Login: jkasten2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Temporal workaround:
> ```nix
>         configfile =
>               builtins.toPath
>               (builtins.toFile "config" (
>                 lib.strings.concatLines [
>                   (builtins.readFile ./config)
>                   "CONFIG_MZEN3=y"
>                 ]
>               ));
> ```
_In my testing, this workaround doesn't seem necessary any more._

@cch000
Your `configfile` attribute don't work for me, EFI setting contained in the file always ignored as I keep getting this error:
```
  error:
       Failed assertions:
       - This kernel does not support the EFI boot stub
```

I doubled checked my `configfile` matches the correct file and it contains these lines:
```
CONFIG_EFI=y
CONFIG_EFI_STUB=y
```

### 2026-11-01 EDIT
So the limitation seems to be is nix doesn't read any (or maybe just some) values from the `configfile` as part of it's validation. I had to add the following to get around the EFT error:
```nix
features = {
  efiBootStub = true; # NOTE: Nix doesn’t read this from our .config file so we must manually add it
};
```

Also note, `boot.initrd.availableKernelModules` isn't account for anything in the `configfile` either. So you may need to edit yours or even add `lib.mkForce` in some cases. (such as if you omitted `ata_piix` in your `configfile`)


Sorry that my issue isn't exactly on topic here. I guess my request is more around wanting values from `configfile` to be handled by nix (via adding them to `structuredExtraConfig` automatically or something related) .

Feel free to ping me for testing `extraStructuredConfig` / `structuredExtraConfig` once a PR is up.
