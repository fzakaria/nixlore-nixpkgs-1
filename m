From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flex-ncat: clean up and provide update script
Date: Sat, 15 Feb 2025 21:48:02 +0000
Message-ID: <382026.rc1957196773@nixpkgs.nixlore.dev>
In-Reply-To: <382026.rc1957194409@nixpkgs.nixlore.dev>
References: <382026@nixpkgs.nixlore.dev> <382026.rc1957194409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382026#discussion_r1957196773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flex-ncat/package.nix b/pkgs/by-name/fl/flex-ncat/package.nix
> @@ -17,11 +18,13 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-RqQMCP9rmdTG5AXLXkIQz0vE7qF+3RZ1BDdVRYoHHQs=";
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

> I was not aware that the update bot’s inability to find newer versions was a precondition to specifying an update script.

Am not saying this. I am asking what your reason to add it is.

> I understood [the documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) as suggesting to provide an update script unconditionally, to make things explicit.

Thanks, I wasn't aware of that. I read it the same way.
