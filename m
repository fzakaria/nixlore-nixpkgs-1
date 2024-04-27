From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 18:13:13 +0000
Message-ID: <301354.rc1581876240@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581802104@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581802104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581876240
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyua/kyua-check-hook.sh b/pkgs/by-name/ky/kyua/kyua-check-hook.sh
> @@ -0,0 +1,10 @@
> +kyuaCheckPhase() {
> +    runHook preCheck
> +    # Kyua expects to save test results in ~/.kyua/store
> +    HOME=$TMPDIR kyua test
> +    runHook postCheck
> +}
> +
> +if [ -z "${dontUseKyuaCheck-}" -a -z "${checkPhase-}" ]; then

Is it really that common? Grepping build-support shows a lot more matches for `\[.* && ` than `\[.* -a `.

Either way, it's not very important so feel free to dismiss.
