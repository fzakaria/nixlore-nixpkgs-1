From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selinux-refpolicy: init 2.20250213
Date: Sun, 06 Apr 2025 13:33:08 +0000
Message-ID: <396155.rc2030153975@nixpkgs.nixlore.dev>
In-Reply-To: <396155.rc2030102221@nixpkgs.nixlore.dev>
References: <396155@nixpkgs.nixlore.dev> <396155.rc2030102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396155#discussion_r2030153975
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selinux-refpolicy/package.nix b/pkgs/by-name/se/selinux-refpolicy/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "selinux-refpolicy";
> +  version = "2.20250213";
> +
> +  src = fetchFromGitHub {
> +    owner = "SELinuxProject";
> +    repo = "refpolicy";
> +    tag = "RELEASE_${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}";

I'm aware but I think it's not necessary for this, this is simpler. If it had 3 components, I think it'd make sense but it'll always be 2 (`[major].[yyyymodd]`).
