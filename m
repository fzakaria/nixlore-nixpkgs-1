From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xtreemfs: fix, format
Date: Mon, 18 Nov 2024 15:06:19 +0000
Message-ID: <356725.rc1846748901@nixpkgs.nixlore.dev>
In-Reply-To: <356725.patch.392b7a8718e3@nixpkgs.nixlore.dev>
References: <356725@nixpkgs.nixlore.dev> <356725.patch.392b7a8718e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356725#discussion_r1846748901
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xtreemfs/default.nix b/pkgs/tools/filesystems/xtreemfs/default.nix
> @@ -29,8 +30,15 @@ stdenv.mkDerivation {
> [...]
> -  buildInputs = [ which attr ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python3
> +    stripJavaArchivesHook
> +  ];
> +  buildInputs = [
> +    which

```suggestion
  nativeBuildInputs = [
    makeWrapper
    python3
    stripJavaArchivesHook
    which
  ];
  buildInputs = [
```
