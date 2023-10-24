From: "arthuraa" <arthuraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.extructures: 0.3.1 -> 0.4.0
Date: Tue, 24 Oct 2023 13:45:30 +0000
Message-ID: <262791.rc1370182868@nixpkgs.nixlore.dev>
In-Reply-To: <262791.rc1368245569@nixpkgs.nixlore.dev>
References: <262791@nixpkgs.nixlore.dev> <262791.rc1368245569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262791#discussion_r1370182868
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/extructures/default.nix b/pkgs/development/coq-modules/extructures/default.nix
> @@ -9,13 +9,15 @@
> [...]
>      { cases = [(range "8.11" "8.18") (isGe "1.12.0") ]; out = "0.3.1"; }
>      { cases = [(range "8.11" "8.14") (isLe "1.12.0") ]; out = "0.3.0"; }
>      { cases = [(range "8.10" "8.12") (isLe "1.12.0") ]; out = "0.2.2"; }
>    ] null;
>  
>    releaseRev = v: "v${v}";
>  
> +  release."0.4.0".sha256 = "sha256:1jbvawwmmczf9algdq81iqnrlmwwl8cxhwyrsi1kq3fmpvanx2f1";

@vbgl I am not sure I understand the issue. When I run

```
$ nix-prefetch-url --type sha256 https://github.com/arthuraa/extructures/archive/refs/tags/v0.4.0.tar.gz
```

I get the following output

```
path is '/nix/store/ka3l2rvylq06sy2fps1g25yb7w3lfgc7-v0.4.0.tar.gz'
1jbvawwmmczf9algdq81iqnrlmwwl8cxhwyrsi1kq3fmpvanx2f1
```

I took this value to fill in the `sha256` field in the format, but you seem to suggest that I should have computed the hash using some other command. How did you do it?
