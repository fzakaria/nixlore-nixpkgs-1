From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 13:29:23 +0000
Message-ID: <301354.rc1581831097@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581467504@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581467504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581831097
X-GitHub-Login: reckenrode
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

That seems to be the standard practice for phase hooks. If the user declares an explicit phase (e.g., `checkPhase`), presumably they want full control over anything.
