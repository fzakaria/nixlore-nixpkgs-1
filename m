From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 13:32:44 +0000
Message-ID: <296718.rc1545671407@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545671407
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +
> +        "${metaName name}-registration" = {
> +          description = "Mautrix-Meta registration generation service - ${metaName name}";
> +
> +          script = ''
> +            # substitute the settings file by environment variables
> +            # in this case read from EnvironmentFile
> +            test -f '${settingsFile cfg}' && rm -f '${settingsFile cfg}'

Why do we need the test? `rm -f` should be fine if the file doesn't exist.
