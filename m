From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hwdata: init at 2.4.1
Date: Sun, 12 Nov 2023 15:54:27 +0000
Message-ID: <266684.rc1390436728@nixpkgs.nixlore.dev>
In-Reply-To: <266684.patch.f78ce1455e2d@nixpkgs.nixlore.dev>
References: <266684@nixpkgs.nixlore.dev> <266684.patch.f78ce1455e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266684#discussion_r1390436728
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9277,6 +9277,8 @@ self: super: with self; {
>  
>    python-hl7 = callPackage ../development/python-modules/python-hl7 { };
>  
> +  python-hwdata = callPackage ../development/python-modules/python-hwdata { };

```suggestion
  python-hwdata = callPackage ../development/python-modules/python-hwdata {
    inherit (pkgs) hwdata;
  };
```

Let's make sure we always get the correct hwdata package, even if someone would package https://pypi.org/project/hwdata/, which would get preferred in this scope.
