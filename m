From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.ovirt-engine-sdk: set meta.broken
Date: Sat, 16 Nov 2024 19:26:02 +0000
Message-ID: <356544.rc1845208435@nixpkgs.nixlore.dev>
In-Reply-To: <356544.patch.66d20ec16fc6@nixpkgs.nixlore.dev>
References: <356544@nixpkgs.nixlore.dev> <356544.patch.66d20ec16fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356544#discussion_r1845208435
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -626,6 +626,10 @@ in
>    ovirt-engine-sdk = attrs: {
>      buildInputs = [ curl libxml2 ];
>      dontBuild = false;
> +    meta.badPlatforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +    ];

```suggestion
    meta.broken = stdenv.isDarwin; # At least until releasing https://github.com/oVirt/ovirt-engine-sdk-ruby/pull/17
```

Is this better method?
