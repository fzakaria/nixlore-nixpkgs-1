From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedit: 5.2.0 -> 5.6.0-unstable-2023-11-19, adopt and rewrite
Date: Sun, 21 Apr 2024 19:07:32 +0000
Message-ID: <297255.r2013501247@nixpkgs.nixlore.dev>
In-Reply-To: <297255@nixpkgs.nixlore.dev>
References: <297255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297255#pullrequestreview-2013501247
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, I got this error on a on a builder with only ipv6 and dns64 configured:
```
jedit-5.6.0-unstable-2023-11-19-ivy-deps> init:
jedit-5.6.0-unstable-2023-11-19-ivy-deps>      [echo] Buildfile for jedit (/tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/build.xml)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 
jedit-5.6.0-unstable-2023-11-19-ivy-deps> check-ivy:
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 
jedit-5.6.0-unstable-2023-11-19-ivy-deps> download-ivy:
jedit-5.6.0-unstable-2023-11-19-ivy-deps>     [mkdir] Created dir: /tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/lib/ivy
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       [get] Getting: https://repo1.maven.org/maven2/org/apache/ivy/ivy/2.2.0/ivy-2.2.0.jar
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       [get] To: /tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/lib/ivy/ivy-2.2.0.jar
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       [get] Error getting https://repo1.maven.org/maven2/org/apache/ivy/ivy/2.2.0/ivy-2.2.0.jar to /tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/lib/ivy/ivy-2.2.0.jar
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 
jedit-5.6.0-unstable-2023-11-19-ivy-deps> BUILD FAILED
jedit-5.6.0-unstable-2023-11-19-ivy-deps> /tmp/nix-build-jedit-5.6.0-unstable-2023-11-19-ivy-deps.drv-0/jEdit-r25703/build.xml:107: java.net.SocketException: Network is unreachable
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.nio.ch.Net.connect0(Native Method)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.nio.ch.Net.connect(Net.java:589)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.nio.ch.Net.connect(Net.java:578)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.nio.ch.NioSocketImpl.connect(NioSocketImpl.java:583)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/java.net.SocksSocketImpl.connect(SocksSocketImpl.java:327)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/java.net.Socket.connect(Socket.java:751)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.security.ssl.SSLSocketImpl.connect(SSLSocketImpl.java:304)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.security.ssl.BaseSSLSocketImpl.connect(BaseSSLSocketImpl.java:181)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.net.NetworkClient.doConnect(NetworkClient.java:183)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:531)
jedit-5.6.0-unstable-2023-11-19-ivy-deps>       at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:636)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.https.HttpsClient.<init>(HttpsClient.java:264)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.https.HttpsClient.New(HttpsClient.java:377)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.getNewHttpClient(AbstractDelegateHttpsURLConnection.java:193)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.http.HttpURLConnection.plainConnect0(HttpURLConnection.java:1237)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.http.HttpURLConnection.plainConnect(HttpURLConnection.java:1123)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.connect(AbstractDelegateHttpsURLConnection.java:179)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at java.base/sun.net.www.protocol.https.HttpsURLConnectionImpl.connect(HttpsURLConnectionImpl.java:141)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at org.apache.tools.ant.taskdefs.Get$GetThread.openConnection(Get.java:778)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at org.apache.tools.ant.taskdefs.Get$GetThread.get(Get.java:688)
jedit-5.6.0-unstable-2023-11-19-ivy-deps> 	at org.apache.tools.ant.taskdefs.Get$GetThread.run(Get.java:678)
```
it builds fine on a ipv4 host however
