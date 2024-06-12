From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onthespot: desktop file
Date: Wed, 12 Jun 2024 19:45:45 +0000
Message-ID: <318658.rc1636994405@nixpkgs.nixlore.dev>
In-Reply-To: <318658.rc1636214784@nixpkgs.nixlore.dev>
References: <318658@nixpkgs.nixlore.dev> <318658.rc1636214784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318658#discussion_r1636994405
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
> @@ -27,6 +28,7 @@ python3.pkgs.buildPythonApplication rec {
>    propagatedBuildInputs = with python3.pkgs; [
>      charset-normalizer
>      defusedxml
> +    ffmpeg

The most correct way would probably be to add  `--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}` to `makeWrapperArgs`, but I believe this has the same side effect. I don't think it would hurt any dependent packages (if any) to have ffmpeg propagated.
