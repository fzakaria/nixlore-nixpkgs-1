From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar-free: add setupHook
Date: Sat, 28 Sep 2024 15:20:23 +0000
Message-ID: <344723.rc1779643006@nixpkgs.nixlore.dev>
In-Reply-To: <344723.rc1778865472@nixpkgs.nixlore.dev>
References: <344723@nixpkgs.nixlore.dev> <344723.rc1778865472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344723#discussion_r1779643006
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unrar-free/setup-hook.sh b/pkgs/by-name/un/unrar-free/setup-hook.sh
> @@ -0,0 +1,5 @@
> +unpackCmdHooks+=(_tryUnrarFree)
> +_tryUnrarFree() {
> +    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
> +    unrar-free x "$curSrc" >/dev/null

I don't know how I missed that... I thought I'd tried this and it worked, but it's fixed now either way.
