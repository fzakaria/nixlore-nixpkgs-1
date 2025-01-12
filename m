From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Sun, 12 Jan 2025 08:20:20 +0000
Message-ID: <321484.rc1912393069@nixpkgs.nixlore.dev>
In-Reply-To: <321484.patch.42574f52056f@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.patch.42574f52056f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1912393069
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -43,17 +43,19 @@ let
> [...]
> +        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
> +          echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
> +          exit 1
> +        fi
> +        cat > netrc <<EOF
> +        machine ${machineName}
> +                login ''$${varBase}USERNAME
> +                password ''$${varBase}PASSWORD

```suggestion
      in ''
        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PAT" ]; then
          echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PAT env vars set." >&2
          exit 1
        fi
        cat > netrc <<EOF
        machine ${machineName}
                login ''$${varBase}USERNAME
                password ''$${varBase}PASSWORD
```
Just a Suggestion to varBase Password to PATs (Personal Access Token) github api password is deprecated as stated by github
> Beginning August 13, 2021, we will no longer accept account passwords when authenticating Git operations on GitHub.com.

[see the follow blog post for more infomation](https://github.blog/security/application-security/token-authentication-requirements-for-git-operations/)

_**You don't have to take this seriously it's just a suggestion**_
