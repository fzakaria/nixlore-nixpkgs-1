From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11iddle: drop
Date: Mon, 10 Mar 2025 12:46:49 +0000
Message-ID: <388568.rc1987217503@nixpkgs.nixlore.dev>
In-Reply-To: <388568.rc1987163478@nixpkgs.nixlore.dev>
References: <388568@nixpkgs.nixlore.dev> <388568.rc1987163478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388568#discussion_r1987217503
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x1/x11idle/package.nix b/pkgs/by-name/x1/x11idle/package.nix
> @@ -6,12 +6,12 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    version = "9.2.4";
>    pname = "x11idle-org";
>  
>    src = fetchurl {
> -    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${version}/contrib/scripts/x11idle.c";
> +    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${finalAttrs.version}/contrib/scripts/x11idle.c";
>      sha256 = "0fc5g57xd6bmghyl214gcff0ni3idv33i3gkr339kgn1mdjljv5g";

```console
$ curl https://code.orgmode.org/bzg/org-mode/raw/release_9.2.4/contrib/scripts/x11idle.c
<html>
<head><title>301 Moved Permanently</title></head>
<body>
<center><h1>301 Moved Permanently</h1></center>
<hr><center>nginx/1.22.1</center>
</body>
</html>
```
That's because the repository has been deleted (?), and now redirects to https://git.savannah.gnu.org/cgit/emacs/org-mode.git/ it seems.
This `fetchurl` is currently fetching an HTML document it seems
