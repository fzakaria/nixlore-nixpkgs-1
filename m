From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Mon, 23 Oct 2023 15:47:40 +0000
Message-ID: <262704.rc1368899726@nixpkgs.nixlore.dev>
In-Reply-To: <262704.rc1367921469@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev> <262704.rc1367921469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#discussion_r1368899726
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

> i'm not sure why that is a hack... that is the intention of pythonPath...

Well, yes and no. At least until now it's only ever been used to propagate the _internal_ library directory of the addon itself. But incidentally it also works to propagate external Python libraries, so that's why I called it a hack. :slightly_smiling_face:
