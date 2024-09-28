From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Sat, 28 Sep 2024 23:00:19 +0000
Message-ID: <341429.rc1779813905@nixpkgs.nixlore.dev>
In-Reply-To: <341429.rc1764655064@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev> <341429.rc1764655064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1779813905
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-vmm-xen/default.nix b/pkgs/applications/qubes/qubes-vmm-xen/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +let
> +  pname = "qubes-vmm-xen";
> +  branch = "4.19";
> +  version = "4.19.0";
> +  revision = "3";
> +  latest = true;
> +
> +  xenPatches = import ../../virtualization/xen/generic/patches.nix {

In #345192 I've moved the generic patch handling (`xenPatches` here, `upstreamPatches` in the normal Xen packages) to the generic builder. https://github.com/NixOS/nixpkgs/blob/787325c0eca67860811cb3a93ea97fb1b64cc54a/pkgs/build-support/xen/default.nix#L116-L124
