From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Mon, 24 Mar 2025 14:07:02 +0000
Message-ID: <390431.rc2010256824@nixpkgs.nixlore.dev>
In-Reply-To: <390431.patch.deac75b41335@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev> <390431.patch.deac75b41335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#discussion_r2010256824
X-GitHub-Login: mattpolzin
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

The licensing may be a bit too granular to represent simply as "one of MIT or GPL3."

The source repository describes the MIT licensed version as having fewer capabilities, but the Nixpkgs version will not be conditionally built with different capabilities depending on the license. Not sure the best option, but perhaps one option is to only list it as GPL3 here and add a code comment about why MIT was omitted.
