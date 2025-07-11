From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-doctor: 2.0.4 -> 7.0.8
Date: Fri, 11 Jul 2025 09:18:27 +0000
Message-ID: <422258.rc2200179885@nixpkgs.nixlore.dev>
In-Reply-To: <422258.patch.96bbead009d3@nixpkgs.nixlore.dev>
References: <422258@nixpkgs.nixlore.dev> <422258.patch.96bbead009d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422258#discussion_r2200179885
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-doctor/package.nix b/pkgs/by-name/an/ansible-doctor/package.nix
> @@ -1,57 +1,56 @@
> [...]
> -  pythonImportsCheck = [
> -    "ansibledoctor"
> -  ];
> +  pythonImportsCheck = [ "ansibledoctor" ];
> +
> +  doInstallCheck = true;
> +
> +  # ansible.errors.AnsibleError: Unable to create local directories(/private/var/empty/.ansible/tmp)

Is this an issue on darwin?
If so, let's do `lib.optionals (!stdenv.hostPlatform.isDarwin)`.
