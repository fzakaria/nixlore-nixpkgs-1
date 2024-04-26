From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 19:43:40 +0000
Message-ID: <301354.rc1581467504@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.a3d75b1d849e@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.a3d75b1d849e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581467504
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyua/kyua-check-hook.sh b/pkgs/by-name/ky/kyua/kyua-check-hook.sh
> @@ -0,0 +1,12 @@
> +kyuaCheckHook() {
> +    # Kyua expects to save test results in ~/.kyua/store
> +    HOME=$TMPDIR kyua test
> +}
> +
> +if [ -z "${dontKyuaCheck-}" ]; then
> +    if [ -z "${checkPhase-}" ]; then

I don't think we can be certain of kyuaCheckHook running if checkPhase is already set this way? Are we sure we don't want to append the hook?
