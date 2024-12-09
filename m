From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpostal: Use real 1.1 release, add data files and enable tests
Date: Mon, 09 Dec 2024 11:11:34 +0000
Message-ID: <362841.rc1875796887@nixpkgs.nixlore.dev>
In-Reply-To: <362841.patch.ea1978d5438c@nixpkgs.nixlore.dev>
References: <362841@nixpkgs.nixlore.dev> <362841.patch.ea1978d5438c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362841#discussion_r1875796887
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpostal/package.nix b/pkgs/by-name/li/libpostal/package.nix
> @@ -1,34 +1,45 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "openvenues";
>      repo = "libpostal";
> -    rev = "v${version}";
> -    sha256 = "sha256-gQTD2LQibaB2TK0SbzoILAljAGExURvDcF3C/TfDXqk=";
> +    # v1.1 is ambiguous, because upstream has both branch and tag with this name
> +    rev = "9c975972985b54491e756efd70e416f18ff97958";

```suggestion
    rev = "9c975972985b54491e756efd70e416f18ff97958";
    rev = "refs/tags/v${version}";
```

That should work.
