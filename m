From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Thu, 02 May 2024 12:54:25 +0000
Message-ID: <306307.rc1587589836@nixpkgs.nixlore.dev>
In-Reply-To: <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev> <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1587589836
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -57,12 +57,20 @@
> [...]
> +      set -e
> +
> +      if [ $exitCode == ${toString exitCode} ]; then
>          if grep -Fw -- "${version}" - <<< "$output"; then
> -          touch $out
> +          echo "$output" > $out
>          else
>            echo "Version string '${version}' not found!" >&2

Not the code you wrote, but we could simplify the control flow here:
```bash
if [ $exitCode != ${toString exitCode} ]; then
  echo ${lib.escapeShellArgs command} "returned a non-zero exit code." >&2
  echo "$output" >&2
  exit 1
elif [ grep -Fw -- "${version}" ]; then
  # ...
else
  # ...
fi
```
