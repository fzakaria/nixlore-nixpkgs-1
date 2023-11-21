From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 21 Nov 2023 11:10:55 +0000
Message-ID: <267259.rc1400414900@nixpkgs.nixlore.dev>
In-Reply-To: <267259.patch.d392a5dab9f1@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev> <267259.patch.d392a5dab9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#discussion_r1400414900
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -1,74 +1,98 @@
> [...]
> +, libayatana-appindicator
> +}:
>  
>  buildPythonApplication rec {
>    pname = "protonvpn-gui";
> -  version = "1.12.0";
> +  # 4.1.0
> +  version = "unstable-2023-10-25";

I'm not that familiar with packaging python, but can you find out the required hashes of the dependencies by the commit hash of the main-application release?

If so and if Proton publishes the commit-hashes with version-numbers on release we should/could from an UX standpoint set the version to 4.1.0 because it would tell the user more in comparison to the official released version on the proton.me-page. WDYT?
