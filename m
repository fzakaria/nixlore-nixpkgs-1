From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Mon, 12 Feb 2024 16:59:44 +0000
Message-ID: <286399.rc1486496124@nixpkgs.nixlore.dev>
In-Reply-To: <286399.rc1485681005@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.rc1485681005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1486496124
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -31,12 +28,61 @@ let
> [...]
> +      # the check failing is what we want, so don't do anything here
> +      typeFails = pkgs.runCommand "test-format-${name}" {} "touch $out";
> +      # bail with some verbose information in case the type check passes
> +      typeSucceeds = pkgs.runCommand "test-format-${name}" {
> +          passAsFile = [ "inputText" ];
> +          testName = name;
> +          # toXML seems to be the only way to stringify input that is generic over *any* data type
> +          inputText = builtins.toXML input;

I was thinking along the lines of "if anyone ever passed a function by accident it'd be really annoying to debug if the failure was in the `builtins.toJSON` call", but since you're advocating for it I'll go with it in the hopes of nobody ever writing *tests* with accidental functions in there ^^
