From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow wrapping extra prefs and policies by relative paths
Date: Fri, 11 Apr 2025 19:13:11 +0000
Message-ID: <397970.rc2040166128@nixpkgs.nixlore.dev>
In-Reply-To: <397970.patch.12ee0234eed4@nixpkgs.nixlore.dev>
References: <397970@nixpkgs.nixlore.dev> <397970.patch.12ee0234eed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397970#discussion_r2040166128
X-GitHub-Login: linsui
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

```suggestion
          extraPoliciesFiles_ = map (file: "${file}") extraPoliciesFiles;
```
