From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 05:34:53 +0000
Message-ID: <265783.rc1398094457@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738247371@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738247371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398094457
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "bitwarden";
> +      repo = "directory-connector";
> +      rev = "v${version}";
> +      hash = "sha256-CgaCnMWNVWCJBypNcdoseVCwD8Mlq4YaWpK+VZT/7Qk=";
> +      leaveDotGit = true;
> +    };
> +

`leaveDotGit` is very hash-fragile. It's an absolute last resort. In fact, I can no longer build your version because the `src` hash doesn't match. This builds for me, and avoids that problem:
```suggestion
      hash = "sha256-PlOtTh+rpTxAv8ajHBDHZuL7yeeLVpbAfKEDPQlejIg=";
     };
 
    postPatch = ''
      jq 'del(.scripts.preinstall)' package.json >package.json.tmp
      mv -f package.json{.tmp,}
    '';
```
Don't forget to also replace `git` with `jq` in the arguments and `nativeBuildInputs`.
