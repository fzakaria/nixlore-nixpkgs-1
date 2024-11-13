From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 15:16:53 +0000
Message-ID: <350777.rc1840558945@nixpkgs.nixlore.dev>
In-Reply-To: <350777.rc1840548505@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.rc1840548505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1840558945
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    categories = [
> +      "Network"
> +      "Dialup"
> +    ];
> +    mimeTypes = [ "x-scheme-handler/globalprotectcallback" ];
> +  };
> +
> +  gpgui = if includeUnfreeGui then (callPackage ./gui.nix { inherit version; }) else null;

> if withGui is set to false, it is not used at all.

Lazy evaluation is nice 🙂. I missed that point in my review. Thanks for catching that.
