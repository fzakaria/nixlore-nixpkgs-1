From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 19:45:43 +0000
Message-ID: <279789.rc1482000027@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482000027
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,94 @@
> [...]
> +
> +extract_path() {
> +  awk '{ gsub(/^.+]\(</, ""); gsub(/>).+/, ""); print }'
> +}
> +
> +main() {
> +  if [[ $# == 0 ]] ; then
> +    usage

Nit: since this is an error condition, the usage message should probably go to stderr:

```suggestion
    usage >&2
```
