From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snicat: 0.0.1 -> 0.0.1-unstable-2024-09-05
Date: Sat, 07 Sep 2024 17:54:47 +0000
Message-ID: <339818.c2336280251@nixpkgs.nixlore.dev>
In-Reply-To: <339818@nixpkgs.nixlore.dev>
References: <339818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339818#issuecomment-2336280251
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, except that the `rev`(actually `version`) makes it try to download https://github.com/CTFd/snicat/archive/0.0.1-unstable-2024-09-05.tar.gz and fail.  I changed it like so:

```diff
diff --git a/pkgs/by-name/sn/snicat/package.nix b/pkgs/by-name/sn/snicat/package.nix
index b7a977392062..38316a5dcfc7 100644
--- a/pkgs/by-name/sn/snicat/package.nix
+++ b/pkgs/by-name/sn/snicat/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "CTFd";
     repo = "snicat";
-    rev = version;
+    rev = "8c8f06e59d5aedb9a97115a4e0eafa75b17a6cdf";
     hash = "sha256-71wVth+VzEnGW8ErWmj6XjhNtVpx/q8lViIA71njwqU=";
   };
```

And tested/confirmed that the application still works, so it looks good to me :)
