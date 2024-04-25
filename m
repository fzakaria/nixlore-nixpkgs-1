From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Thu, 25 Apr 2024 15:08:02 +0000
Message-ID: <306791.rc1579668233@nixpkgs.nixlore.dev>
In-Reply-To: <306791.rc1579662218@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev> <306791.rc1579662218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#discussion_r1579668233
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -255,14 +264,15 @@ self = stdenv.mkDerivation {
>      (lib.mesonEnable "gallium-va" false)
>      (lib.mesonEnable "gallium-xa" false)
>      (lib.mesonEnable "lmsensors" false)
> +  ] ++ lib.optionals enableTeflon [
> +    (lib.mesonBool "teflon" true)

There was something weird with `-Dteflon=false` but I'll check again.
