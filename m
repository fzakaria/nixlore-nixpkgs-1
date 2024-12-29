From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 12:53:26 +0000
Message-ID: <368924.rc1899125951@nixpkgs.nixlore.dev>
In-Reply-To: <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899125951
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      "i686-linux-gnu"
> +    else
> +      throw "unsupported platform for NDI SDK";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "ndi-6";
> +  version = versionJSON.version;
> +  majorVersion = builtins.head (builtins.splitVersion version);

```suggestion
  majorVersion = lib.versions.major version;
```
You've reimplemented [`lib.versions.major`](https://noogle.dev/f/lib/versions/major).
