From: "gautaz" <11046232+gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-search-python: fix for proxies issue
Date: Mon, 07 Apr 2025 15:49:36 +0000
Message-ID: <396845.patch.59f90ff09934@nixpkgs.nixlore.dev>
In-Reply-To: <396845@nixpkgs.nixlore.dev>
References: <396845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396845/commits/59f90ff099340b2574ae2f8fe94c94629a812f18
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../youtube-search-python/default.nix         |  2 +
 .../fix-httpx-proxies.patch                   | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/youtube-search-python/fix-httpx-proxies.patch

diff --git a/pkgs/development/python-modules/youtube-search-python/default.nix b/pkgs/development/python-modules/youtube-search-python/default.nix
index 344427e53e16..325b541fa7f4 100644
--- a/pkgs/development/python-modules/youtube-search-python/default.nix
+++ b/pkgs/development/python-modules/youtube-search-python/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-RWjR12ns1+tLuDZfBO7G42TF9w7sezdl9UPa67E1/PU=";
   };
 
+  patches = [ ./fix-httpx-proxies.patch ];
+
   propagatedBuildInputs = [ httpx ];
 
   pythonImportsCheck = [ "youtubesearchpython" ];
diff --git a/pkgs/development/python-modules/youtube-search-python/fix-httpx-proxies.patch b/pkgs/development/python-modules/youtube-search-python/fix-httpx-proxies.patch
new file mode 100644
index 000000000000..ff3860bfaff0
--- /dev/null
+++ b/pkgs/development/python-modules/youtube-search-python/fix-httpx-proxies.patch
@@ -0,0 +1,39 @@
+--- a/youtubesearchpython/core/requests.py
++++ b/youtubesearchpython/core/requests.py
+@@ -11,29 +11,28 @@ class RequestCore:
+         self.proxy = {}
+         http_proxy = os.environ.get("HTTP_PROXY")
+         if http_proxy:
+-            self.proxy["http://"] = http_proxy
++            self.proxy["http://"] = httpx.HTTPTransport(proxy=http_proxy)
+         https_proxy = os.environ.get("HTTPS_PROXY")
+         if https_proxy:
+-            self.proxy["https://"] = https_proxy
++            self.proxy["https://"] = httpx.HTTPTransport(proxy=https_proxy)
+
+     def syncPostRequest(self) -> httpx.Response:
+-        return httpx.post(
++        return httpx.Client(mounts=self.proxy).post(
+             self.url,
+             headers={"User-Agent": userAgent},
+             json=self.data,
+-            timeout=self.timeout,
+-            proxies=self.proxy
++            timeout=self.timeout
+         )
+
+     async def asyncPostRequest(self) -> httpx.Response:
+-        async with httpx.AsyncClient(proxies=self.proxy) as client:
++        async with httpx.AsyncClient(mounts=self.proxy) as client:
+             r = await client.post(self.url, headers={"User-Agent": userAgent}, json=self.data, timeout=self.timeout)
+             return r
+
+     def syncGetRequest(self) -> httpx.Response:
+-        return httpx.get(self.url, headers={"User-Agent": userAgent}, timeout=self.timeout, cookies={'CONSENT': 'YES+1'}, proxies=self.proxy)
++        return httpx.Client(mounts=self.proxy).get(self.url, headers={"User-Agent": userAgent}, timeout=self.timeout, cookies={'CONSENT': 'YES+1'})
+
+     async def asyncGetRequest(self) -> httpx.Response:
+-        async with httpx.AsyncClient(proxies=self.proxy) as client:
++        async with httpx.AsyncClient(mounts=self.proxy) as client:
+             r = await client.get(self.url, headers={"User-Agent": userAgent}, timeout=self.timeout, cookies={'CONSENT': 'YES+1'})
+             return r
