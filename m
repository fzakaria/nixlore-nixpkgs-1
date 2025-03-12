From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 12 Mar 2025 01:48:34 +0000
Message-ID: <388679.rc1990403555@nixpkgs.nixlore.dev>
In-Reply-To: <388679.rc1989417631@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.rc1989417631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1990403555
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    pref("app.update.enabled", false);
> +    pref("browser.crashReports.unsubmittedCheck.enabled", false);
> +  '';
> +
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "waterfox";
> +  version = version;

This is incorrect. You should use `inherit version;`.
