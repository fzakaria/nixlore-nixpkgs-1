From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Mon, 06 Oct 2025 12:39:07 +0000
Message-ID: <418363.rc2406043273@nixpkgs.nixlore.dev>
In-Reply-To: <418363.rc2405742118@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.rc2405742118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2406043273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.torproject.org";
> +    owner = "tpo";
> +    repo = "onion-services/onionbalance";
> +    rev = version;
> +    hash = "sha256-amwKP9LJ7aHPECNUNTluFpgIFSRLxR7eHQxBxW5574I=";
> +  };
> +  propagatedBuildInputs = with python313Packages; [

```suggestion
  dependencies = with python3Packages; [
```
also we should not pin a python version unless necessary
