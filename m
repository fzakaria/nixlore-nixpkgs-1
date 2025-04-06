From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selinux-refpolicy: init 2.20250213
Date: Sun, 06 Apr 2025 10:02:17 +0000
Message-ID: <396155.rc2030102221@nixpkgs.nixlore.dev>
In-Reply-To: <396155.patch.a48c82e6f5e2@nixpkgs.nixlore.dev>
References: <396155@nixpkgs.nixlore.dev> <396155.patch.a48c82e6f5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396155#discussion_r2030102221
X-GitHub-Login: JohnRTitor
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

So the resultant string would be like: `2_20250213`

I think it would be better to have it use `lib.replaceStrings`.[^1]

[^1]: https://noogle.dev/f/lib/replaceStrings
