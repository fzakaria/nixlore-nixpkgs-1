From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:19:14 +0000
Message-ID: <373563.rc1918195114@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918195114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  dependencies = [
> +    pyyaml
> +    blst
> +  ];
> +
> +  postPatch = ''
> +    # unvendor "blst"

```suggestion
  postPatch =
  # unvendor "blst"
  ''
```
Prefer leaving comments outside of nix strings. This allows changing/removing them without causing any rebuilds.
Of course, here it is not likely to be the case, but it is a good habit to keep.
