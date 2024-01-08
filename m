From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: add meta.mainProgram
Date: Mon, 08 Jan 2024 04:04:32 +0000
Message-ID: <279490.rc1444158476@nixpkgs.nixlore.dev>
In-Reply-To: <279490.patch.52e8e10740de@nixpkgs.nixlore.dev>
References: <279490@nixpkgs.nixlore.dev> <279490.patch.52e8e10740de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279490#discussion_r1444158476
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -100,5 +100,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/stefanberger/swtpm";
>      license = licenses.bsd3;
>      maintainers = [ maintainers.baloo ];
> +    mainProgram = finalAttrs.pname;

This is supposed to be static, much like the `repo` attribute in the `fetchFromGitHub` function. See #275550.
