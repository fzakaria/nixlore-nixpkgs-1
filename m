From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mitmproxy: 11.1.3 -> 12.0.0
Date: Fri, 02 May 2025 23:28:34 +0000
Message-ID: <403044.rc2072235430@nixpkgs.nixlore.dev>
In-Reply-To: <403044.rc2070683284@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev> <403044.rc2070683284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044#discussion_r2072235430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-linux/fix-mitmproxy-linux-redirector-path.diff b/pkgs/development/python-modules/mitmproxy-linux/fix-mitmproxy-linux-redirector-path.diff
> @@ -0,0 +1,13 @@
> [...]
> +index 7c50254..68aea37 100644
> +--- a/mitmproxy-linux/mitmproxy_linux/__init__.py
> ++++ b/mitmproxy-linux/mitmproxy_linux/__init__.py
> +@@ -12,6 +12,8 @@ def executable_path() -> Path:
> +     for development setups this may invoke cargo to build it.
> +     """
> + 
> ++    return "@mitmproxy-linux-redirector@"

We do similar things in many places and this continues to work with ca-derivations, they are getting rewritten before the build is finally copied to the nix store.

Using a relative paths here would just require many .. .
