From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3drive: init at 1.11.2
Date: Tue, 28 Jan 2025 10:05:43 +0000
Message-ID: <376825.rc1931879852@nixpkgs.nixlore.dev>
In-Reply-To: <376825.r2577737930@nixpkgs.nixlore.dev>
References: <376825@nixpkgs.nixlore.dev> <376825.r2577737930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376825#discussion_r1931879852
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1134,6 +1134,12 @@ lib.mapAttrs mkLicense ({
>      fullName = "Ruby License";
>    };
>  
> +  s3drive = {
> +    spdxId = "S3Drive";
> +    fullName = "S3Drive License";
> +    url = "https://s3drive.app/terms";
> +  };

This should be `free = false` for sure.  But is it worth having a licenses.nix entry for a bespoke EULA for a single piece of software?  You could just use lib.licenses.unfree.
