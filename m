From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Tue, 04 Jun 2024 15:40:42 +0000
Message-ID: <306216.rc1626241163@nixpkgs.nixlore.dev>
In-Reply-To: <306216.rc1623660701@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.rc1623660701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1626241163
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-SV78OVRGzy2zFLT3xqeUtbjlh81Z97PVao18P3h/8dI=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/helper/helper.cpp --replace-fail "/usr/sbin/modprobe" "${kmod}/bin/modprobe"
> +    substituteInPlace src/helper/mcontrolcenter.helper.service --replace-fail "/usr" "$out"
> +  '';

These changes should be applied in latest commit
