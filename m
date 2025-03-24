From: "kernelwernel" <kernelwernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Mon, 24 Mar 2025 14:15:28 +0000
Message-ID: <390431.rc2010272245@nixpkgs.nixlore.dev>
In-Reply-To: <390431.rc2010256824@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev> <390431.rc2010256824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#discussion_r2010272245
X-GitHub-Login: kernelwernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  meta = {
> +    description = "VM detection library and tool";
> +    homepage = "https://github.com/kernelwernel/VMAware";
> +    changelog = "https://github.com/kernelwernel/VMAware/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      gpl3
> +      mit
> +    ];

I think the MIT version would be best. The repository has a vcpkg that's MIT-based only because it's far more likely that the use case is for proprietary software on Windows. 

I'm not sure about the most likely use case in Linux, but it should be noted that the MIT and GPL differences are very minimal and not a huge deal in itself. 

There's also the aspect that people might unknowingly import a GPL package without checking the license, so I'd say having MIT as a default is much safer.
