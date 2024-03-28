From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: Add localRootDir to ReadWritePaths
Date: Thu, 28 Mar 2024 20:55:38 +0000
Message-ID: <298892.rc1543637857@nixpkgs.nixlore.dev>
In-Reply-To: <298892.rc1543128513@nixpkgs.nixlore.dev>
References: <298892@nixpkgs.nixlore.dev> <298892.rc1543128513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298892#discussion_r1543637857
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -783,6 +783,8 @@ in
>          # This working directory is required to find stuff like the set of
>          # onboarding files:
>          WorkingDirectory = "${cfg.package}/share/outline";
> +        # In case this directory is not in /var/lib/outline, it needs to be made writable explicitly
> +        ReadWritePaths = cfg.storage.localRootDir;

Fixed with 4a46f0d. Thanks for the feedback 🙇
