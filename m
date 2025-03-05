From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.guidata: skip crashing tests on darwin
Date: Wed, 05 Mar 2025 08:42:09 +0000
Message-ID: <387050.rc1980941880@nixpkgs.nixlore.dev>
In-Reply-To: <387050.patch.04e9a8e5ba8b@nixpkgs.nixlore.dev>
References: <387050@nixpkgs.nixlore.dev> <387050.patch.04e9a8e5ba8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387050#discussion_r1980941880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
> @@ -62,6 +65,19 @@ buildPythonPackage rec {
>      export QT_QPA_PLATFORM=offscreen
>    '';
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [

Would have been nice to notify upstream about this. Although they'd probably wouldn't have responded fast enough to solve this, broadly speaking they are very helpful and kind.
