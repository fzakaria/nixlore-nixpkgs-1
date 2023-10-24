From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 20:16:50 +0000
Message-ID: <263203.rc1370766323@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.f827f7ad7b8b@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.f827f7ad7b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370766323
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -302,6 +307,11 @@ in
>              ln --symbolic "$wrapperDir" "${wrapperDir}"
>            fi
>          '';
> +      in {
> +        Type = "oneshot";
> +        ExecStart = "${wrapperScript}";

why not just toss the script into the `script` option?
