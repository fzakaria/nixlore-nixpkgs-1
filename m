From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow wrapping extra prefs and policies by relative paths
Date: Fri, 11 Apr 2025 20:02:59 +0000
Message-ID: <397970.rc2040237350@nixpkgs.nixlore.dev>
In-Reply-To: <397970.rc2040166128@nixpkgs.nixlore.dev>
References: <397970@nixpkgs.nixlore.dev> <397970.rc2040166128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397970#discussion_r2040237350
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -366,6 +366,8 @@ let
>            sourceBinary = "${browser}/${executablePath}";
>            libDir = if isDarwin then "${appPath}/Contents/Resources" else "lib/${libName}";
>            prefsDir = if isDarwin then "${libDir}/browser/defaults/preferences" else "${libDir}/defaults/pref";
> +          extraPrefsFiles_ = builtins.map (file: "${file}") extraPrefsFiles;
> +          extraPoliciesFiles_ = builtins.map (file: "${file}") extraPoliciesFiles;

tbf, every instance of `map` in this file specifies `builtins`, the only barenaked one is near the bottom of the file
