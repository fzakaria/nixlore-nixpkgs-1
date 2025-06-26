From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: add a hook for libpng-config users
Date: Thu, 26 Jun 2025 19:24:30 +0000
Message-ID: <408783.rc2169807442@nixpkgs.nixlore.dev>
In-Reply-To: <408783.patch.1f0895a6cd1e@nixpkgs.nixlore.dev>
References: <408783@nixpkgs.nixlore.dev> <408783.patch.1f0895a6cd1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408783#discussion_r2169807442
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/setup-hook.sh b/pkgs/development/libraries/libpng/setup-hook.sh
> @@ -0,0 +1,4 @@
> +libpngConfigToPATH() {
> +    PATH="@dev@/bin:$PATH"
> +}
> +postHooks+=(libpngConfigToPATH)

Shouldn't it be added only if the libpng is in `nativeBuildInputs`?
```suggestion
addEnvHooks "$hostOffset" libpngConfigToPATH
```
