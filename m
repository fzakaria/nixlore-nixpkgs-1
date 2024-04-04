From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fspy: mark insecure due to vendoring ancient Electron
Date: Thu, 04 Apr 2024 04:26:54 +0000
Message-ID: <301400.rc1550894991@nixpkgs.nixlore.dev>
In-Reply-To: <301400.rc1550825835@nixpkgs.nixlore.dev>
References: <301400@nixpkgs.nixlore.dev> <301400.rc1550825835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301400#discussion_r1550894991
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fspy/default.nix b/pkgs/applications/misc/fspy/default.nix
> @@ -19,6 +19,7 @@ in appimageTools.wrapType2 {
>      description = "A cross platform app for quick and easy still image camera matching";
>      license = licenses.gpl3;
>      homepage = "https://fspy.io/";
> +    knownVulnerabilities = [ "Vendors ancient Electron" ];

Done, though it’s [actually Electron 2.0](https://github.com/stuffmatic/fSpy/blob/v1.0.3/yarn.lock#L2569-L2570) (branch tip is 8, but we’re getting the release build).
