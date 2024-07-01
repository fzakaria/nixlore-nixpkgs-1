From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jaxlib: fetchAttrs reproducibility
Date: Mon, 01 Jul 2024 00:38:58 +0000
Message-ID: <323681.rc1660344283@nixpkgs.nixlore.dev>
In-Reply-To: <323681.patch.02a1df4741c6@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev> <323681.patch.02a1df4741c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681#discussion_r1660344283
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -374,13 +374,20 @@ let
> [...]
> +              x86_64-linux = "";
> +              aarch64-linux = "";
>              }
>          ).${effectiveStdenv.system} or (throw "jaxlib: unsupported system: ${effectiveStdenv.system}");
> +
> +        # Non-reproducible fetch https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2184940546
> +        preInstall = ''
> +          cat << \EOF > "$bazelOut/external/go_sdk/versions.json"

Note: the file has to exist, otherwise bazel-build will attempt a re-download.
Note: the original file looks something like

```
[
 {
  "version": "go1.23rc1",
  "stable": false,
  "files": [
   {
    "filename": "go1.23rc1.src.tar.gz",
    "os": "",
    "arch": "",
    "version": "go1.23rc1",
    "sha256": "6e9c4765872808663ccf0b937e5637c7df67146943fa6e8909a81a0d129c8045",
    "size": 28156320,
    "kind": "source"
   },
   {
    "filename": "go1.23rc1.aix-ppc64.tar.gz",
    "os": "aix",
    "arch": "ppc64",
    "version": "go1.23rc1",
    "sha256": "d0cfbc6fda8a6fa993e24b42ebe77cd1109fb7200cb315a90ce72d75c78075fc",
    "size": 97662103,
    "kind": "archive"
   },
   {
    "filename": "go1.23rc1.darwin-amd64.tar.gz",
```
