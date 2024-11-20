From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpitPlugins.cockpit-machines: init at 323
Date: Wed, 20 Nov 2024 13:17:45 +0000
Message-ID: <357323.rc1850301554@nixpkgs.nixlore.dev>
In-Reply-To: <357323.patch.709ce890ae0f@nixpkgs.nixlore.dev>
References: <357323@nixpkgs.nixlore.dev> <357323.patch.709ce890ae0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357323#discussion_r1850301554
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16964,6 +16964,9 @@ with pkgs;
>      protobuf = protobuf_21;
>    };
>  
> +  cockpitPlugins = recurseIntoAttrs
> +    (callPackage ./cockpit-plugins.nix {} cockpit);

```suggestion
    (callPackage ./cockpit-plugins.nix { });
```

And modify the `cockpit-plugins` scope to receive `cockpit` as parameter.
