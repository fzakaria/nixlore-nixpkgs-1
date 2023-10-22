From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Sun, 22 Oct 2023 17:52:43 +0000
Message-ID: <262704.rc1367945079@nixpkgs.nixlore.dev>
In-Reply-To: <262704.rc1367921469@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev> <262704.rc1367921469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#discussion_r1367945079
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "firsttris";
> +    repo = "plugin.video.sendtokodi";
> +    rev = "v${version}";
> +    hash = "sha256-Ga+9Q7x8+sEmQmteHbSyCahZ/T/l28BAEM84w7bf7z8=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    inputstreamhelper

I've given this a try, and using `propagatedBuildInputs` doesn't work because the Python path used by the Kodi wrapper doesn't get adapted. Instead, I've amended the MR to propagate the Python build path via `passthru.pythonPath`. This version works for me and allows us to get rid of the bundled libraries.

I'm not quite sure how much of a hack we consider this to be, but it feels rather natural to me personally. No other Kodi addon does this though, so you might disagree :sweat_smile:
