From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: add a hook for libpng-config users
Date: Mon, 06 Oct 2025 11:22:42 +0000
Message-ID: <408783.rc2405797107@nixpkgs.nixlore.dev>
In-Reply-To: <408783.rc2169807442@nixpkgs.nixlore.dev>
References: <408783@nixpkgs.nixlore.dev> <408783.rc2169807442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408783#discussion_r2405797107
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/setup-hook.sh b/pkgs/development/libraries/libpng/setup-hook.sh
> @@ -0,0 +1,4 @@
> +libpngConfigToPATH() {
> +    PATH="@dev@/bin:$PATH"
> +}
> +postHooks+=(libpngConfigToPATH)

No, adding `libpng` to `nativeBuildInputs` would be counterproductive, since then the `libpng-config` will be for the build platform.
