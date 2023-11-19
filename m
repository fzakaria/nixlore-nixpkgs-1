From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 1.0.0 -> unstable-2023.11.18
Date: Sun, 19 Nov 2023 09:17:18 +0000
Message-ID: <268443.rc1398361573@nixpkgs.nixlore.dev>
In-Reply-To: <268443.patch.12797719690b@nixpkgs.nixlore.dev>
References: <268443@nixpkgs.nixlore.dev> <268443.patch.12797719690b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268443#discussion_r1398361573
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -1,14 +1,26 @@
> [...]
> +, libglvnd
> +, libXrandr
> +}:
> +
> +stdenv.mkDerivation {
>    pname = "gpu-screen-recorder";
> -  version = "1.0.0";
> +  version = "2023.11.18";

Is this an actual version number or just the commit date?

I'd recommend this in the latter case:

```suggestion
  version = "unstable-2023-11-18";
```

I first was confused that this might be some untagged release. Tools like nix-update use the same format when referencing commits from a branch.
