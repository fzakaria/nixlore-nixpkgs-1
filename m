From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Thu, 17 Apr 2025 16:19:19 +0000
Message-ID: <396518.rc2049280090@nixpkgs.nixlore.dev>
In-Reply-To: <396518.rc2048411686@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.rc2048411686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2049280090
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "Experimental open source slicer for masked stereolithography (resin) printers";
> +    homepage = "https://connorcode.com/projects/mslicer";
> +    changelog = "https://github.com/connorslade/mslicer/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ colinsane ];
> +    platforms = lib.platforms.linux;

the package provides 4 binaries:
- goo_format
- mslicer
- remote_send
- slicer

of these, i'd guess users are interested in `bin/mslicer` 85-90% of the time; is that enough that i should mark `mslicer` as the "main program"?
