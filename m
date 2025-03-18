From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 18 Mar 2025 07:51:12 +0000
Message-ID: <389441.rc2000403870@nixpkgs.nixlore.dev>
In-Reply-To: <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2000403870
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pygobject3
> +  ];
> +
> +  optional-dependencies = [
> +    ladspaPlugins
> +    # pulse-vumeter
> +    # noise-suppression-for-voice
> +  ];

```suggestion
```
So, I just had another look and it seems this is actually a bit more complicated.
The first problem is that optional-dependencies only works for Python packages, and none of these are Python packages. (missed that earlier)
The second is that the package loads ladspaPlugins only from a hardcoded path, see the next comment for a fix.
