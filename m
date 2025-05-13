From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Tue, 13 May 2025 15:37:51 +0000
Message-ID: <406638.rc2087128557@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2086437609@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2086437609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2087128557
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -1,22 +1,388 @@
> [...]
> +      # Xen Libraries and the `xl` command-line utility.
> +      lgpl21Only
> +      # Development headers in $dev/include.
> +      mit
> +    ];
> +
> +    teams = [ teams.xen ];
> +    knownVulnerabilities = optional (versionOlder finalAttrs.version minSupportedVersion) "The Xen Project Hypervisor version ${finalAttrs.version} is no longer supported by the Xen Project Security Team. See https://xenbits.xenproject.org/docs/unstable/support-matrix.html";

I would argue that it is easy to understand what the difference between `optional` and `optionals`, and for nixpkgs it is a useful knowledge, as everything else uses `optional` when singleton array is wanted
