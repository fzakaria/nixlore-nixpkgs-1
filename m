From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 22:24:03 +0000
Message-ID: <324693.rc1685822854@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685822854
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  # Double unlock in x86 guest IRQ handling. (4.16 - 4.19-rc3)
> +  "XSA_458" = xsaPatch {
> +    name = "458";
> +    hash = "sha256-yHI9Sp/7Ed40iIYQ/HOOIULlfzAzL0c0MGqdF+GR+AQ=";
> +  };
> +}

Here's what I propose, which also considers @LeSuisse's request above:
```suggestion
  # Xen Security Advisory #458: (4.16 - 4.19-rc3)
  #
  #                 Double unlock in x86 guest IRQ handling
  # An optional feature of PCI MSI called "Multiple Message" allows a device
  # to use multiple consecutive interrupt vectors.  Unlike for MSI-X, the
  # setting up of these consecutive vectors needs to happen all in one go.
  # In this handling an error path could be taken in different situations,
  # with or without a particular lock held. This error path wrongly releases
  # the lock even when it is not currently held.
  #            The patch below fixes this security vulnerability.
  "XSA_458" = xsaPatch {
    id = "458";
    name = "Double unlock in x86 guest IRQ handling";
    cve = "CVE-2024-31143";
    hash = "sha256-yHI9Sp/7Ed40iIYQ/HOOIULlfzAzL0c0MGqdF+GR+AQ=";
  };
```
