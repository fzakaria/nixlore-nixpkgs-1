From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: unpin go
Date: Fri, 02 Feb 2024 23:26:04 +0000
Message-ID: <282237.rc1476869724@nixpkgs.nixlore.dev>
In-Reply-To: <282237.rc1467155694@nixpkgs.nixlore.dev>
References: <282237@nixpkgs.nixlore.dev> <282237.rc1467155694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282237#discussion_r1476869724
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/go120-compatibility.patch b/pkgs/tools/networking/ssl-proxy/go120-compatibility.patch
> @@ -0,0 +1,18 @@
> [...]
> +
> +--- a/reverseproxy/reverseproxy.go
> ++++ b/reverseproxy/reverseproxy.go
> +@@ -32,7 +32,7 @@ func newDirector(target *url.URL, extraDirector func(*http.Request)) func(*http.
> + 		} else {
> + 			req.URL.RawQuery = targetQuery + "&" + req.URL.RawQuery
> + 		}
> +-		if _, ok := req.Header["User-Agent"]; !ok {

Yes.  Thanks a lot for pushing it to upstream.
