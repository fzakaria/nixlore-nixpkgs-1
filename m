From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Tue, 13 Feb 2024 18:55:17 +0000
Message-ID: <287792.rc1488426379@nixpkgs.nixlore.dev>
In-Reply-To: <287792.patch.f74855a4f0f4@nixpkgs.nixlore.dev>
References: <287792@nixpkgs.nixlore.dev> <287792.patch.f74855a4f0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792#discussion_r1488426379
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -184,6 +185,16 @@ let
>      src = k3sRepo;
>      vendorHash = k3sVendorHash;
>  
> +    patches =
> +      # Disable: Add runtime checking of golang version
> +      lib.optional (lib.versionAtLeast k3sVersion "1.29")

```suggestion
      lib.optional (lib.versionAtLeast k3sVersion "1.29")
```
As the other versions also need this, it will be necessary to make a single PR.
I'll prepare it.
