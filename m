From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Fri, 19 Sep 2025 21:09:02 +0000
Message-ID: <398456.rc2364532929@nixpkgs.nixlore.dev>
In-Reply-To: <398456.rc2072594676@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev> <398456.rc2072594676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#discussion_r2364532929
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1488,6 +1488,7 @@ let
>      optionName: replacementInstructions:
>      { options, ... }:
>      {
> +      key = "removedOptionModule#" + concatStringsSep "_" optionName;

Hi @roberth. Thank you for your review and the changes you proposed! Sorry it took some time to get back to it.

Even though I'm not opposed to them, I'd like to understand your position better regarding the both proposed changes, as I have some concerns.

> * `#` is commonly used for identifying a component within a resource/document/file, but `removedOptionModule` isn't like a structure of things.

I was proposing this sign because the option can be considered an entity in a set of options removed with `removedOptionModule`.

> * Let's make the serialization [injective](https://en.wikipedia.org/wiki/Injective_function) with `toJSON`. (This may also be quicker with fewer interpreted function calls, but probably not measurably so)

May I ask what benefits JSON-injectivity will provide, especially when the `key` as a whole isn't JSON-injective?
I see it'll make the key less predictable for humans and will essentially necessitate the use of `toJSON` in `disabledModules`.

```nix
disabledModules = [
     # e.g. this
     { key = "removedOptionModule:" ++ builtins.toJSON [ "boot" "loader" "raspberryPi" ]; }
     # instead of this
     { key = "removedOptionModule#boot_loader_raspberryPi"; }
  ];
```

If going the ultimate the way of JSON-injectivity, we could then even use
```nix
key = builtins.toJSON { removedOptionModule = [ "boot" "loader" "raspberryPi" ]; };
# produces "{\"removedOptionModule\":[\"boot\",\"loader\",\"raspberryPi\"]}"
```
as a `key`. That would also go inline with your suggestion for `:`.
I would really appreciate if you could tell me a couple of words about your motivation, so that we could find even better solution.
