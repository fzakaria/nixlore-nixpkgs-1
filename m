From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi: 8.5.6 -> 8.6.9
Date: Sat, 16 Nov 2024 08:56:23 +0000
Message-ID: <355103.rc1844940223@nixpkgs.nixlore.dev>
In-Reply-To: <355103.rc1844909244@nixpkgs.nixlore.dev>
References: <355103@nixpkgs.nixlore.dev> <355103.rc1844909244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355103#discussion_r1844940223
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = "Controller for Ubiquiti UniFi access points";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.unfree;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      globin
> +      patryk27
> +    ];

`with lib;` is the more common pattern and since both snippets do the same thing, I don't think it's worth changing it here - you'll say `don't use with lib;`, in two weeks someone will say `use with lib;` etc.; unless there's a specific official style recommendation, I'd keep whatever's there already.
