From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 19:56:07 +0000
Message-ID: <342138.rc1912525520@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912525520
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -378,11 +445,30 @@ in {
>                    };
>  
>                    devices = mkOption {
> -                    type = types.listOf types.str;
> +                    type = types.oneOf [

nit: I think it would be slightly more convenient to restructure this as a `listOf (oneOf [str (submodule ...)]`. Then people would be able to intermix string devices alongside structured devices with encryption passwords. For example:

```nix
devices = [
   "deviceId1"
   {
      deviceId = "deviceId2";
      encryptionPassword = "/path/to/secret";
   }
];
```

Edit: Just saw your comment here:

> Not sure how applicable it is to change the type of devices, but the current way where it's a list of strings is relatively clunky and differs from syncthing's structure. But that can be changed.

That's fair. To address my concern I propose that we deprecate the old way with the intent of moving entirely to an attrset in the future. We don't have to do the deprecation in this PR, though.
