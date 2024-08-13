From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Tue, 13 Aug 2024 22:13:09 +0000
Message-ID: <332612.rc1715997166@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1715997166
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -233,3 +233,26 @@ installShellCompletion() {
> [...]
> +#
> +# Install each argument to $outputBin
> +installBin() {
> +    local path
> +    for path in "$@"; do
> +        if (( "${NIX_DEBUG:-0}" >= 1 )); then
> +            echo "installBin: installing $path"
> +        fi

As of #331560, this is `nixWarnLog "installBin: installing $path"`. Can also use the following:

* nixChattyLog
* nixDebugLog
* nixErrorLog (this is always)
* nixInfoLog
* nixNoticeLog
* nixTalkativeLog
* nixVomitLog
* nixWarnLog
