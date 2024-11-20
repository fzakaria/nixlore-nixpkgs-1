From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Wed, 20 Nov 2024 07:56:56 +0000
Message-ID: <341253.rc1849786441@nixpkgs.nixlore.dev>
In-Reply-To: <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev> <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#discussion_r1849786441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  source =
> +    {
> +      x86_64-linux = {
> +        name = "${pname}_${version}_amd64";
> +        hash = "sha256-23yG60O8oxO3kWf4ZM0b8MXU+Dh3K3eQ2Mn7p7aX+DM=";
> +      };
> +    }
> +    .${hostPlatform.system} or (throw "${hostPlatform.system} is unsupported.");

```suggestion
    .${stdenv.hostPlatform.system} or (throw "${stdenv.hostPlatform.system} is unsupported.");
```
