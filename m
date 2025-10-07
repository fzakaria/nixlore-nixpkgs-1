From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Tue, 07 Oct 2025 09:15:46 +0000
Message-ID: <375635.rc2409961711@nixpkgs.nixlore.dev>
In-Reply-To: <375635.patch.ab9fb88c9df7@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev> <375635.patch.ab9fb88c9df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#discussion_r2409961711
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clamav.nix b/nixos/tests/clamav.nix
> @@ -0,0 +1,45 @@
> [...]
> +          ${lib.getExe' pkgs.clamav "sigtool"} --sha256 testfile > $out
> +        ''
> +      }";
> +
> +      # Test using /opt as the ClamAV on-access scanner-protected directory.
> +      systemd.tmpfiles.settings."10-testdir"."/opt".d = { };
> +    };
> +  };

I naively thought that the EICAR file would always trigger, but this is definitely better so that we don't have the EICAR string in the repo (imagine!). Thank you for coming up with this solution
