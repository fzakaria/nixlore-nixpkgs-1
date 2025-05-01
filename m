From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mitmproxy: 11.1.3 -> 12.0.0
Date: Thu, 01 May 2025 19:13:54 +0000
Message-ID: <403044.rc2070683284@nixpkgs.nixlore.dev>
In-Reply-To: <403044.patch.f69a189f1ef8@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev> <403044.patch.f69a189f1ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044#discussion_r2070683284
X-GitHub-Login: boltzmannrain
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

Not sure how robust is it to put absolute "$out" store paths into code, maybe it could fail to be updated in content-addressed case. Using env or something python-specific relative to install location might be an option.

But doesn't look like a blocker for update
