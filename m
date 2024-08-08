From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Thu, 08 Aug 2024 12:42:28 +0000
Message-ID: <332501.rc1709411040@nixpkgs.nixlore.dev>
In-Reply-To: <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1709411040
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,54 @@
> [...]
> +}
> +
> +appendToVersionsFile() {
> +  local architecture="$1"
> +  local operating_system="$2"
> +  local url="$3"
> +  local hash="$4"
> +  cat >> "$VERSIONS_FILE" << EOF

See previous comment:
```suggestion
  local file="$1"
  local architecture="$2"
  local operating_system="$3"
  local url="$4"
  local hash="$5"
  cat >> "$file" << EOF
```
