From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib tests: Add system parameter
Date: Thu, 29 Feb 2024 00:42:11 +0000
Message-ID: <291936.rc1506842756@nixpkgs.nixlore.dev>
In-Reply-To: <291936.r1907711052@nixpkgs.nixlore.dev>
References: <291936@nixpkgs.nixlore.dev> <291936.r1907711052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291936#discussion_r1506842756
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -118,7 +118,7 @@ expectFailure() {
>          die "$expr evaluated successfully to $result, but it was expected to fail"
>      fi
>      stderr=$(<"$tmp/stderr")
> -    if [[ ! "$stderr" =~ $expectedErrorRegex ]]; then
> +    if ! grep -E "$expectedErrorRegex" <<< $stderr; then

Unfortunately this only seems to check the first line of the regex. It doesn't seem like `grep` supports that. So I think we should stick with the bash regex match for now.
