From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Wed, 13 Nov 2024 21:41:10 +0000
Message-ID: <341429.rc1841208420@nixpkgs.nixlore.dev>
In-Reply-To: <341429.patch.49093fe598e7@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev> <341429.patch.49093fe598e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1841208420
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13510,6 +13510,10 @@ self: super: with self; {
>  
>    quaternion = callPackage ../development/python-modules/quaternion { };
>  
> +  qubes-vmm-pyxen = toPythonModule (pkgs.qubes-vmm-xen.override {

```suggestion
  qubes-vmm-xen = toPythonModule (pkgs.qubes-vmm-xen.override {
```

py prefix was there because I wasn't sure how to access non-overidden packages from python module.

I don't like name collisions here, but it seems to be norm (e.g see hwdata/python3Packages.hwdata)
