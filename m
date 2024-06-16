From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Sun, 16 Jun 2024 16:10:03 +0000
Message-ID: <320266.rc1641912280@nixpkgs.nixlore.dev>
In-Reply-To: <320266@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1641912280
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionInstallHook/hook.sh b/pkgs/by-name/ve/versionInstallHook/hook.sh
> @@ -0,0 +1,56 @@
> +_handleCmdOutput(){
> +    local versionOutput cmdProgram chdir
> +    cmdProgram=./"$(basename "$1")"
> +    chdir="$(dirname "$1")"

I'd prefer if a different workdir is used, since this will pass on programs which only works when in CWD, a pretty serious failure mode. Root might be a decent alternative
