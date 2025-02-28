From: "Ch1keen" <gihoong7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ronin: 2.1.0 -> 2.1.1
Date: Fri, 28 Feb 2025 14:11:17 +0000
Message-ID: <385806.patch.925bd8578792@nixpkgs.nixlore.dev>
In-Reply-To: <385806@nixpkgs.nixlore.dev>
References: <385806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385806/commits/925bd85787929928cad26607945361922eda4b65
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ronin/Gemfile.lock | 156 +++++++-------
 pkgs/tools/security/ronin/default.nix  |  12 +-
 pkgs/tools/security/ronin/gemset.nix   | 273 ++++++++++++++-----------
 3 files changed, 255 insertions(+), 186 deletions(-)

diff --git a/pkgs/tools/security/ronin/Gemfile.lock b/pkgs/tools/security/ronin/Gemfile.lock
index 6877829aa857..876112d72155 100644
--- a/pkgs/tools/security/ronin/Gemfile.lock
+++ b/pkgs/tools/security/ronin/Gemfile.lock
@@ -21,27 +21,29 @@ GEM
       tzinfo (~> 2.0, >= 2.0.5)
     addressable (2.8.7)
       public_suffix (>= 2.0.2, < 7.0)
-    async (2.21.1)
+    async (2.23.0)
       console (~> 1.29)
       fiber-annotation
-      io-event (~> 1.6, >= 1.6.5)
-    async-dns (1.3.0)
-      async-io (~> 1.15)
-    async-http (0.86.0)
+      io-event (~> 1.9)
+      metrics (~> 0.12)
+      traces (~> 0.15)
+    async-dns (1.4.1)
+      async
+      io-endpoint
+    async-http (0.87.0)
       async (>= 2.10.2)
       async-pool (~> 0.9)
       io-endpoint (~> 0.14)
       io-stream (~> 0.6)
       metrics (~> 0.12)
-      protocol-http (~> 0.43)
-      protocol-http1 (>= 0.28.1)
+      protocol-http (~> 0.49)
+      protocol-http1 (~> 0.30)
       protocol-http2 (~> 0.22)
       traces (~> 0.10)
     async-io (1.43.2)
       async
-    async-pool (0.10.2)
+    async-pool (0.10.3)
       async (>= 1.25)
-      traces
     base64 (0.2.0)
     benchmark (0.4.0)
     bigdecimal (3.1.9)
@@ -49,16 +51,17 @@ GEM
     combinatorics (0.5.0)
     command_kit (0.6.0)
     command_mapper (0.3.2)
-    concurrent-ruby (1.3.4)
-    connection_pool (2.4.1)
-    console (1.29.2)
+    concurrent-ruby (1.3.5)
+    connection_pool (2.5.0)
+    console (1.29.3)
       fiber-annotation
       fiber-local (~> 1.1)
       json
+    csv (3.3.2)
     date (3.4.1)
     drb (2.2.1)
-    dry-configurable (1.2.0)
-      dry-core (~> 1.0, < 2)
+    dry-configurable (1.3.0)
+      dry-core (~> 1.1)
       zeitwerk (~> 2.6)
     dry-core (1.1.0)
       concurrent-ruby (~> 1.0)
@@ -71,31 +74,31 @@ GEM
       concurrent-ruby (~> 1.0)
       dry-core (~> 1.1)
       zeitwerk (~> 2.6)
-    dry-schema (1.13.4)
+    dry-schema (1.14.0)
       concurrent-ruby (~> 1.0)
       dry-configurable (~> 1.0, >= 1.0.1)
-      dry-core (~> 1.0, < 2)
-      dry-initializer (~> 3.0)
-      dry-logic (>= 1.4, < 2)
-      dry-types (>= 1.7, < 2)
+      dry-core (~> 1.1)
+      dry-initializer (~> 3.2)
+      dry-logic (~> 1.5)
+      dry-types (~> 1.8)
       zeitwerk (~> 2.6)
-    dry-struct (1.6.0)
-      dry-core (~> 1.0, < 2)
-      dry-types (>= 1.7, < 2)
+    dry-struct (1.7.1)
+      dry-core (~> 1.1)
+      dry-types (~> 1.8, >= 1.8.2)
       ice_nine (~> 0.11)
       zeitwerk (~> 2.6)
-    dry-types (1.7.2)
+    dry-types (1.8.2)
       bigdecimal (~> 3.0)
       concurrent-ruby (~> 1.0)
       dry-core (~> 1.0)
       dry-inflector (~> 1.0)
       dry-logic (~> 1.4)
       zeitwerk (~> 2.6)
-    dry-validation (1.10.0)
+    dry-validation (1.11.1)
       concurrent-ruby (~> 1.0)
-      dry-core (~> 1.0, < 2)
-      dry-initializer (~> 3.0)
-      dry-schema (>= 1.12, < 2)
+      dry-core (~> 1.1)
+      dry-initializer (~> 3.2)
+      dry-schema (~> 1.14)
       zeitwerk (~> 2.6)
     fake_io (0.1.0)
     ferrum (0.16)
@@ -109,18 +112,19 @@ GEM
       fiber-storage
     fiber-storage (1.0.0)
     hexdump (1.0.1)
-    i18n (1.14.6)
+    i18n (1.14.7)
       concurrent-ruby (~> 1.0)
     ice_nine (0.11.2)
     io-console (0.8.0)
-    io-endpoint (0.14.0)
-    io-event (1.7.5)
+    io-endpoint (0.15.2)
+    io-event (1.9.0)
     io-stream (0.6.1)
-    irb (1.14.3)
+    irb (1.15.1)
+      pp (>= 0.6.0)
       rdoc (>= 4.0.0)
       reline (>= 0.4.2)
-    json (2.9.1)
-    logger (1.6.4)
+    json (2.10.1)
+    logger (1.6.6)
     metrics (0.12.1)
     mini_portile2 (2.8.8)
     minitest (5.25.4)
@@ -130,17 +134,17 @@ GEM
     net-ftp (0.3.8)
       net-protocol
       time
-    net-imap (0.5.5)
+    net-imap (0.5.6)
       date
       net-protocol
     net-pop (0.1.2)
       net-protocol
     net-protocol (0.2.2)
       timeout
-    net-smtp (0.5.0)
+    net-smtp (0.5.1)
       net-protocol
     nio4r (2.7.4)
-    nokogiri (1.18.1)
+    nokogiri (1.18.3)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
     nokogiri-diff (0.3.0)
@@ -150,22 +154,25 @@ GEM
       nokogiri (~> 1.0)
     open_namespace (0.4.2)
     pagy (6.5.0)
+    pp (0.6.2)
+      prettyprint
+    prettyprint (0.2.0)
     protocol-hpack (1.5.1)
-    protocol-http (0.47.1)
-    protocol-http1 (0.28.1)
+    protocol-http (0.49.0)
+    protocol-http1 (0.30.0)
       protocol-http (~> 0.22)
-    protocol-http2 (0.22.0)
+    protocol-http2 (0.22.1)
       protocol-hpack (~> 1.4)
-      protocol-http (~> 0.18)
-    psych (5.2.2)
+      protocol-http (~> 0.47)
+    psych (5.2.3)
       date
       stringio
     public_suffix (6.0.1)
-    puma (6.5.0)
+    puma (6.6.0)
       nio4r (~> 2.0)
     python-pickle (0.2.0)
     racc (1.8.1)
-    rack (2.2.10)
+    rack (2.2.11)
     rack-protection (3.2.0)
       base64 (>= 0.1.0)
       rack (~> 2.2, >= 2.2.4)
@@ -174,18 +181,18 @@ GEM
     rack-user_agent (0.5.3)
       rack (>= 1.5)
       woothee (>= 1.0.0)
-    rdoc (6.10.0)
+    rdoc (6.12.0)
       psych (>= 4.0.0)
-    redis (5.3.0)
+    redis (5.4.0)
       redis-client (>= 0.22.0)
-    redis-client (0.23.0)
+    redis-client (0.23.2)
       connection_pool
     redis-namespace (1.11.0)
       redis (>= 4)
     reline (0.6.0)
       io-console (~> 0.5)
     robots (0.10.1)
-    ronin (2.1.0)
+    ronin (2.1.1)
       async-io (~> 1.0)
       open_namespace (~> 0.4)
       ronin-app (~> 0.1)
@@ -232,26 +239,28 @@ GEM
       sinatra (~> 3.0)
       sinatra-contrib (~> 3.0)
       sinatra-flash (~> 0.3)
-    ronin-code-asm (1.0.0)
+    ronin-code-asm (1.0.1)
       ruby-yasm (~> 0.3)
-    ronin-code-sql (2.1.0)
+    ronin-code-sql (2.1.1)
       ronin-support (~> 1.0)
-    ronin-core (0.2.0)
+    ronin-core (0.2.1)
       command_kit (~> 0.5)
+      csv (~> 3.0)
       irb (~> 1.0)
       reline (~> 0.1)
-    ronin-db (0.2.0)
+    ronin-db (0.2.1)
       ronin-core (~> 0.2)
       ronin-db-activerecord (~> 0.2)
       ronin-support (~> 1.0)
       sqlite3 (~> 1.0)
-    ronin-db-activerecord (0.2.0)
+    ronin-db-activerecord (0.2.1)
       activerecord (~> 7.0)
       uri-query_params (~> 0.6)
     ronin-dns-proxy (0.1.0)
       async-dns (~> 1.0)
       ronin-support (~> 1.0)
-    ronin-exploits (1.1.0)
+    ronin-exploits (1.1.1)
+      csv (~> 3.0)
       ronin-code-sql (~> 2.0)
       ronin-core (~> 0.2)
       ronin-payloads (~> 0.1, >= 0.1.1)
@@ -272,15 +281,17 @@ GEM
       async-dns (~> 1.0)
     ronin-listener-http (0.1.0)
       async-http (~> 0.60)
-    ronin-masscan (0.1.0)
+    ronin-masscan (0.1.1)
+      csv (~> 3.0)
       ronin-core (~> 0.2)
       ronin-db (~> 0.2)
       ruby-masscan (~> 0.1)
-    ronin-nmap (0.1.0)
+    ronin-nmap (0.1.1)
+      csv (~> 3.0)
       ronin-core (~> 0.2)
       ronin-db (~> 0.2)
       ruby-nmap (~> 1.0)
-    ronin-payloads (0.2.0)
+    ronin-payloads (0.2.1)
       ronin-code-asm (~> 1.0)
       ronin-core (~> 0.2)
       ronin-post_ex (~> 0.1)
@@ -305,22 +316,24 @@ GEM
       wordlist (~> 1.0, >= 1.0.3)
     ronin-repos (0.2.0)
       ronin-core (~> 0.2)
-    ronin-support (1.1.0)
+    ronin-support (1.1.1)
       addressable (~> 2.0)
+      base64 (~> 0.1)
       chars (~> 0.3, >= 0.3.2)
       combinatorics (~> 0.4)
       hexdump (~> 1.0)
       uri-query_params (~> 0.8)
-    ronin-support-web (0.1.0.1)
+    ronin-support-web (0.1.1)
       nokogiri (~> 1.4)
       nokogiri-ext (~> 0.1)
       ronin-support (~> 1.1)
       websocket (~> 1.2)
-    ronin-vulns (0.2.0)
+    ronin-vulns (0.2.1)
+      base64 (~> 0.1)
       ronin-core (~> 0.2)
       ronin-db (~> 0.2)
       ronin-support (~> 1.0, >= 1.0.1)
-    ronin-web (2.0.0)
+    ronin-web (2.0.1)
       nokogiri (~> 1.4)
       nokogiri-diff (~> 0.2)
       open_namespace (~> 0.4)
@@ -338,20 +351,21 @@ GEM
     ronin-web-browser (0.1.0)
       ferrum (~> 0.13)
       ronin-support (~> 1.0)
-    ronin-web-server (0.1.1)
+    ronin-web-server (0.1.2)
       rack (~> 2.2)
       rack-user_agent (~> 0.5)
       ronin-support (~> 1.0)
       sinatra (~> 3.0)
       webrick (~> 1.0)
-    ronin-web-session_cookie (0.1.0)
+    ronin-web-session_cookie (0.1.1)
+      base64 (~> 0.1)
       python-pickle (~> 0.1)
       rack-session (~> 1.0)
       ronin-support (~> 1.1)
-    ronin-web-spider (0.2.0)
+    ronin-web-spider (0.2.1)
       ronin-support (~> 1.0)
       spidr (~> 0.7)
-    ronin-web-user_agents (0.1.0)
+    ronin-web-user_agents (0.1.1)
     ronin-wordlists (0.1.0)
       ronin-core (~> 0.2)
       wordlist (~> 1.1)
@@ -365,7 +379,8 @@ GEM
       command_mapper (~> 0.1)
     ruby2_keywords (0.0.5)
     securerandom (0.4.1)
-    sidekiq (7.3.7)
+    sidekiq (7.3.9)
+      base64
       connection_pool (>= 2.3.0)
       logger
       rack (>= 2.2.4)
@@ -383,18 +398,19 @@ GEM
       tilt (~> 2.0)
     sinatra-flash (0.3.0)
       sinatra (>= 1.0.0)
-    spidr (0.7.1)
+    spidr (0.7.2)
+      base64 (~> 0.1)
       nokogiri (~> 1.3)
     sqlite3 (1.7.3)
       mini_portile2 (~> 2.8.0)
-    stringio (3.1.2)
+    stringio (3.1.5)
     tdiff (0.4.0)
     thread-local (1.1.0)
-    tilt (2.5.0)
+    tilt (2.6.0)
     time (0.4.1)
       date
     timeout (0.4.3)
-    traces (0.14.1)
+    traces (0.15.2)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
     uri-query_params (0.8.2)
@@ -406,7 +422,7 @@ GEM
     websocket-extensions (0.1.5)
     woothee (1.13.0)
     wordlist (1.1.1)
-    zeitwerk (2.7.1)
+    zeitwerk (2.7.2)
 
 PLATFORMS
   ruby
diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
index d5a3a0080bda..de85e6926b3e 100644
--- a/pkgs/tools/security/ronin/default.nix
+++ b/pkgs/tools/security/ronin/default.nix
@@ -3,12 +3,14 @@
   bundlerEnv,
   bundlerUpdateScript,
   defaultGemConfig,
+  ronin,
+  testers,
   yasm,
 }:
 
-bundlerEnv {
+bundlerEnv rec {
   name = "ronin";
-  version = "2.1.0";
+  version = "2.1.1";
   gemdir = ./.;
 
   gemConfig = defaultGemConfig // {
@@ -29,6 +31,12 @@ bundlerEnv {
 
   passthru.updateScript = bundlerUpdateScript "ronin";
 
+  passthru.tests.version = testers.testVersion {
+    package = ronin;
+    command = "ronin --version";
+    version = "ronin ${version}";
+  };
+
   meta = with lib; {
     description = "Free and Open Source Ruby toolkit for security research and development";
     homepage = "https://ronin-rb.dev";
diff --git a/pkgs/tools/security/ronin/gemset.nix b/pkgs/tools/security/ronin/gemset.nix
index 9c659d5efd54..f79533844e9f 100644
--- a/pkgs/tools/security/ronin/gemset.nix
+++ b/pkgs/tools/security/ronin/gemset.nix
@@ -64,26 +64,31 @@
       "console"
       "fiber-annotation"
       "io-event"
+      "metrics"
+      "traces"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17aq671gzxsv1irmqjcj7p7vm4jpmy74hw2x1f3r7i71xnfgcq2x";
+      sha256 = "0p29xccd3y96m7yb15yr96j362cz855ramn2x83g5z2642ag68w3";
       type = "gem";
     };
-    version = "2.21.1";
+    version = "2.23.0";
   };
   async-dns = {
-    dependencies = [ "async-io" ];
+    dependencies = [
+      "async"
+      "io-endpoint"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1czw1dcz18yx0piqjamf2x0h2zbqzh0r4h6g0mn515rkxsz6z67z";
+      sha256 = "0nyz9fbbl2kmvfmc30h2qqij11rfbwjxps60xqhml94lild0shh2";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.4.1";
   };
   async-http = {
     dependencies = [
@@ -101,10 +106,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c2dfbpfyhjd12dypd5sv8sfdr3j75abvc9lnyp0q5jqzprz76sd";
+      sha256 = "100s02s6cxzccsr5fdvi4yx7fzscps429mnaabiiwyxpggdz0pzv";
       type = "gem";
     };
-    version = "0.86.0";
+    version = "0.87.0";
   };
   async-io = {
     dependencies = [ "async" ];
@@ -118,18 +123,15 @@
     version = "1.43.2";
   };
   async-pool = {
-    dependencies = [
-      "async"
-      "traces"
-    ];
+    dependencies = [ "async" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b1miyfdj2rm7f5br0ibrm27zqp984nhnqc600xg48xdqr7b5rr6";
+      sha256 = "12h0cmbw8sjlbfkng94wmb9d5mkrpc468ms40mnkvz9lrkggjhmm";
       type = "gem";
     };
-    version = "0.10.2";
+    version = "0.10.3";
   };
   base64 = {
     groups = [ "default" ];
@@ -206,20 +208,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
+      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
       type = "gem";
     };
-    version = "1.3.4";
+    version = "1.3.5";
   };
   connection_pool = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x32mcpm2cl5492kd6lbjbaf17qsssmpx9kdyr7z1wcif2cwyh0g";
+      sha256 = "1z7bag6zb2vwi7wp2bkdkmk7swkj6zfnbsnc949qq0wfsgw94fr3";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.5.0";
   };
   console = {
     dependencies = [
@@ -231,10 +233,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mkwwz5ry6hbn328fb3myr86zsc6lg0f7w1dlbfmjw043ddbgndg";
+      sha256 = "00bd8bcra7sh9cnr9xm83gqv7npj15ksjpq2hkm0g36m3634v5dd";
       type = "gem";
     };
-    version = "1.29.2";
+    version = "1.29.3";
+  };
+  csv = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kmx36jjh2sahd989vcvw74lrlv07dqc3rnxchc5sj2ywqsw3w3g";
+      type = "gem";
+    };
+    version = "3.3.2";
   };
   date = {
     groups = [ "default" ];
@@ -265,10 +277,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yp4psw39zj7iydrk8fjlb29rlv3fhq2fap6dn83z1cnbcpnwfrx";
+      sha256 = "1a5g30p7kzp37n9w3idp3gy70hzkj30d8j951lhw2zsnb0l8cbc8";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "1.3.0";
   };
   dry-core = {
     dependencies = [
@@ -335,10 +347,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ahx9fam9lq31pl9iszw5k18xvyfaqfdk9mlgqs2shdyw16n9sya";
+      sha256 = "1aa2ywjw2lwag18141z0b3sz3a2rgwinna1gpdy5jh1029g62h7c";
       type = "gem";
     };
-    version = "1.13.4";
+    version = "1.14.0";
   };
   dry-struct = {
     dependencies = [
@@ -351,10 +363,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rnlgn4wif0dvkvi10xwh1vd1q6mp35q6a7lwva0zmbc79dh4drp";
+      sha256 = "1bjkxrmsi8wbymkx44fm0fyv89zpcw0a09np67ak4sd34hx92022";
       type = "gem";
     };
-    version = "1.6.0";
+    version = "1.7.1";
   };
   dry-types = {
     dependencies = [
@@ -369,10 +381,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sn4n13jj8x27n07yv2s7zp0c5cdlwsbh21laqm5f7ikhp10y67z";
+      sha256 = "03zcngwfpq0nx9wmxma0s1c6sb3xxph93q8j7dy75721d7d9lkn8";
       type = "gem";
     };
-    version = "1.7.2";
+    version = "1.8.2";
   };
   dry-validation = {
     dependencies = [
@@ -386,10 +398,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b7aik6bmnpi956qfigkidi5wd5c8xw3wgghah7mfwlpc9szsaim";
+      sha256 = "11c0zx0irrawi028xsljpyw8kwxzqrhf7lv6nnmch4frlashp43h";
       type = "gem";
     };
-    version = "1.10.0";
+    version = "1.11.1";
   };
   fake_io = {
     groups = [ "default" ];
@@ -465,10 +477,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k31wcgnvcvd14snz0pfqj976zv6drfsnq6x8acz10fiyms9l8nw";
+      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
       type = "gem";
     };
-    version = "1.14.6";
+    version = "1.14.7";
   };
   ice_nine = {
     groups = [ "default" ];
@@ -495,20 +507,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0damgyz4pxw64isv7lwvsxa4vcbybnr8wh3g5147z8hsxwsm4xai";
+      sha256 = "09cghz7i1hpvz2skc0k0h6i60551mc2wafmlfn02hi9rd2xr0zhy";
       type = "gem";
     };
-    version = "0.14.0";
+    version = "0.15.2";
   };
   io-event = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s2ja3x17ffakc5iq56js0bp0wrqdvyhcbz5a9m3nnzks06wkywr";
+      sha256 = "1hag7zbmsvkbmv0486bxqvnngym4mhsj32aywwmklr5d21k2n9jc";
       type = "gem";
     };
-    version = "1.7.5";
+    version = "1.9.0";
   };
   io-stream = {
     groups = [ "default" ];
@@ -522,6 +534,7 @@
   };
   irb = {
     dependencies = [
+      "pp"
       "rdoc"
       "reline"
     ];
@@ -529,30 +542,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lh71mn0mszffwvxgiwlp1zyr38kw8d9iqsvbk7fk2j3y7rg2my4";
+      sha256 = "1478m97wiy6nwg6lnl0szy39p46acsvrhax552vsh1s2mi2sgg6r";
       type = "gem";
     };
-    version = "1.14.3";
+    version = "1.15.1";
   };
   json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "048danb0x10mpch6mf88mky35zjn6wk4hpbqq68ssbq58i3fzgfj";
+      sha256 = "1p4l5ycdxfsr8b51gnvlvhq6s21vmx9z4x617003zbqv3bcqmj6x";
       type = "gem";
     };
-    version = "2.9.1";
+    version = "2.10.1";
   };
   logger = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rrf3y8j3fjjmn74d2i3l85pjm7yhvl8xgz7684hac92j8fbj9xn";
+      sha256 = "05s008w9vy7is3njblmavrbdzyrwwc1fsziffdr58w9pwqj8sqfx";
       type = "gem";
     };
-    version = "1.6.4";
+    version = "1.6.6";
   };
   metrics = {
     groups = [ "default" ];
@@ -628,10 +641,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ak8w6ypw4lba1y1mdmqwvkrh84ps6h9kd7hn029h9k85j9sirmb";
+      sha256 = "1rgva7p9gvns2ndnqpw503mbd36i2skkggv0c0h192k8xr481phy";
       type = "gem";
     };
-    version = "0.5.5";
+    version = "0.5.6";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -661,10 +674,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0amlhz8fhnjfmsiqcjajip57ici2xhw089x7zqyhpk51drg43h2z";
+      sha256 = "0dh7nzjp0fiaqq1jz90nv4nxhc2w359d7c199gmzq965cfps15pd";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.5.1";
   };
   nio4r = {
     groups = [ "default" ];
@@ -685,10 +698,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xc4qs4izky1zgafabzykbxk8lc4dq6aivgxmfv3ciy3jrzbw66z";
+      sha256 = "0npx535cs8qc33n0lpbbwl0p9fi3a5bczn6ayqhxvknh9yqw77vb";
       type = "gem";
     };
-    version = "1.18.1";
+    version = "1.18.3";
   };
   nokogiri-diff = {
     dependencies = [
@@ -735,6 +748,27 @@
     };
     version = "6.5.0";
   };
+  pp = {
+    dependencies = [ "prettyprint" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zxnfxjni0r9l2x42fyq0sqpnaf5nakjbap8irgik4kg1h9c6zll";
+      type = "gem";
+    };
+    version = "0.6.2";
+  };
+  prettyprint = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
   protocol-hpack = {
     groups = [ "default" ];
     platforms = [ ];
@@ -750,10 +784,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05rzzf5minb77ahj2cjkkqbsh7a686b678xvn16d2kxn22rq9w5a";
+      sha256 = "1dvpyl26q3zm2ca1sys9r8lp5qryy8i6glaq4vdi4jd71sk9lhdm";
       type = "gem";
     };
-    version = "0.47.1";
+    version = "0.49.0";
   };
   protocol-http1 = {
     dependencies = [ "protocol-http" ];
@@ -761,10 +795,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ijjp4jn7wbwcvms1gra4pdp4zm1cngy22pgb81ch68wy95p85jc";
+      sha256 = "0sn3r9rzkwxwix1c8af1njwzxf1nmhn0xmi39pz0jsfa9hd9d4ll";
       type = "gem";
     };
-    version = "0.28.1";
+    version = "0.30.0";
   };
   protocol-http2 = {
     dependencies = [
@@ -775,10 +809,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04q5m5sbrqm92dsdhlris0p93pjd007hg7kf4dmfrr79r9rr8fla";
+      sha256 = "0s575j0xp1xkb37640fgw7ldyy4hln8ji9nm9ysyk4p7hdq6x5li";
       type = "gem";
     };
-    version = "0.22.0";
+    version = "0.22.1";
   };
   psych = {
     dependencies = [
@@ -789,10 +823,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aq6k7zw1pi022q4ilpfn78l1gka17kn9krqdh45is6khmy4gad4";
+      sha256 = "1vjrx3yd596zzi42dcaq5xw7hil1921r769dlbz08iniaawlp9c4";
       type = "gem";
     };
-    version = "5.2.2";
+    version = "5.2.3";
   };
   public_suffix = {
     groups = [ "default" ];
@@ -810,10 +844,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wl9q4fl8gvhwdpfxghx6jdqi4508287pcgiwi96sdbzmdfbglcl";
+      sha256 = "11xd3207k5rl6bz0qxhcb3zcr941rhx7ig2f19gxxmdk7s3hcp7j";
       type = "gem";
     };
-    version = "6.5.0";
+    version = "6.6.0";
   };
   python-pickle = {
     groups = [ "default" ];
@@ -840,10 +874,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ax778fsfvlhj7c11n0d1wdcb8bxvkb190a9lha5d91biwzyx9g4";
+      sha256 = "12mv97fz3jp6nl4bc36wiqwdiivv5lgqcpfnan91w20rzapljk22";
       type = "gem";
     };
-    version = "2.2.10";
+    version = "2.2.11";
   };
   rack-protection = {
     dependencies = [
@@ -890,10 +924,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1niyzaiwz155nhardgxiin44j1wnrsp73pwwl8xxzj9si0hm0rnv";
+      sha256 = "1q2nkyk6r3m15a2an7lwm4ilkcxzdh3j93s4ib8sbzqb0xp70vvx";
       type = "gem";
     };
-    version = "6.10.0";
+    version = "6.12.0";
   };
   redis = {
     dependencies = [ "redis-client" ];
@@ -901,10 +935,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cbjvb61kx2p1mjg2z55mw80760h6d8dnxszqkq8g4c8mv2i1y3b";
+      sha256 = "0syhyw1bp9nbb0fvcmm58y1c6iav6xw6b4bzjz1rz2j1d7c012br";
       type = "gem";
     };
-    version = "5.3.0";
+    version = "5.4.0";
   };
   redis-client = {
     dependencies = [ "connection_pool" ];
@@ -912,10 +946,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k0qbbxxzinffqmsvgw5avqbpzpwip0p2qyh98c872xhl578i0qz";
+      sha256 = "1yin53x7d817rs55gyw93acc5fbbjfbd4vayz7z5q5f8h9kanfz3";
       type = "gem";
     };
-    version = "0.23.0";
+    version = "0.23.2";
   };
   redis-namespace = {
     dependencies = [ "redis" ];
@@ -978,10 +1012,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x2wjhzm6zqbasfilwmpj16398ysmh2yy9v60863jwmb041bfrdw";
+      sha256 = "1zhlq8xjay0143kl6ix70daxs4cqs00vf3yhn96pifqnn9l7p4ww";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.1.1";
   };
   ronin-app = {
     dependencies = [
@@ -1024,10 +1058,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0faic3m95nhr7wrh7visdj45qaah7dvnl0afl4a5gmy6ybij16zl";
+      sha256 = "01qn97lsln0izrns2bwmh980qzf02ba864y66hxkxf50nm2vcign";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.0.1";
   };
   ronin-code-sql = {
     dependencies = [ "ronin-support" ];
@@ -1035,14 +1069,15 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z6ynbrbzlkab1fbhccghr2xm6dak9xb2djqjlc6nai3fdhid1v8";
+      sha256 = "19db7ayhhyvzkdyms81brfsilkk9xccikakhwch3zy3kbmdzrr6w";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.1.1";
   };
   ronin-core = {
     dependencies = [
       "command_kit"
+      "csv"
       "irb"
       "reline"
     ];
@@ -1050,10 +1085,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v4k4acqaz9sb052bd8x45m9j82d6z0bvqzdav44x2r5fy7dyadx";
+      sha256 = "0h5zd5b4fh5rx1cn4r9n6abw1y7izr4imx2fcc6rn014w4zq1i2b";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   ronin-db = {
     dependencies = [
@@ -1066,10 +1101,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "109bal7b6shghwcshjzcbpxfr5nkx49i1cf0pj5hxf9b9z98zlk8";
+      sha256 = "07rksw32aakr4y7j03ba12cbvvciv6snf4xql2imwa1571x7b5z3";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   ronin-db-activerecord = {
     dependencies = [
@@ -1080,10 +1115,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16y5b9a0m808snwhjs6iddxa2380r1l11yspblvxzy1b3srvx1ha";
+      sha256 = "10f4h6vz9axmzcnp7rrmqbkmp38z0sw8i6vvqljcnc0f0r71vzap";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   ronin-dns-proxy = {
     dependencies = [
@@ -1101,6 +1136,7 @@
   };
   ronin-exploits = {
     dependencies = [
+      "csv"
       "ronin-code-sql"
       "ronin-core"
       "ronin-payloads"
@@ -1114,10 +1150,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yqqv1ssa08aryvzwyg9s18m2mgvxc0j8cjmh6v6iyyvnk79z1l0";
+      sha256 = "1spirikck7a1adsn0lz8s9qwgjci09yah24qz58b38kqh1f4kvs2";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.1.1";
   };
   ronin-fuzzer = {
     dependencies = [
@@ -1173,6 +1209,7 @@
   };
   ronin-masscan = {
     dependencies = [
+      "csv"
       "ronin-core"
       "ronin-db"
       "ruby-masscan"
@@ -1181,13 +1218,14 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03r27dhsr9wmh8060imqn9l57fl1gwjyxi9r4rhxxlsl9bgnisjc";
+      sha256 = "0g4vq16qqrrmdr8nsg1kyl7w7v7p61j8kk0lkjwg4i22lyz8w464";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.1.1";
   };
   ronin-nmap = {
     dependencies = [
+      "csv"
       "ronin-core"
       "ronin-db"
       "ruby-nmap"
@@ -1196,10 +1234,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wgy4wywmbcjgc41v0xwqas1063gi12j791yqzwnz7h5wsmf69c3";
+      sha256 = "0xf7hdxd3vl9lkmx4hlq75jgvv4qzk01v34fdwgxny6r684lngd4";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.1.1";
   };
   ronin-payloads = {
     dependencies = [
@@ -1213,10 +1251,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16002162x9rgzxqxfgpk1xgf8in1hf7n56w2zyq32mpbpnn4agsv";
+      sha256 = "0bzw3y3m1p743ifandylmfgdlfx8j03iv8ii5wih18gyv6h0q27x";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   ronin-post_ex = {
     dependencies = [
@@ -1271,6 +1309,7 @@
   ronin-support = {
     dependencies = [
       "addressable"
+      "base64"
       "chars"
       "combinatorics"
       "hexdump"
@@ -1280,10 +1319,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ap094r3j35s9nv9n891s78ddzfixg27fbfcqrm9r3j2k4m9slrn";
+      sha256 = "0dff85yirfzdskchzhx2vd0l39vndw76iddayii1hgwffqwmbr9f";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.1.1";
   };
   ronin-support-web = {
     dependencies = [
@@ -1296,13 +1335,14 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h6gpvhf0gcm3k04kbpvkbykfp5prhhmgv1b2p1y4b5gx5ym5dax";
+      sha256 = "09gg2zmapg9qyrsszfn0w2qsdrh7jx50hbbq77b52dqz3jxvy4qc";
       type = "gem";
     };
-    version = "0.1.0.1";
+    version = "0.1.1";
   };
   ronin-vulns = {
     dependencies = [
+      "base64"
       "ronin-core"
       "ronin-db"
       "ronin-support"
@@ -1311,10 +1351,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jq26cblzxf8mmbs8mx6xmkqn9qd2ahha1mgmsawdfacci6vb94d";
+      sha256 = "11pmxl73g6wdk702g6rz4igy207a8bq8yfm8n8hwaq8v8bw2y1rx";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   ronin-web = {
     dependencies = [
@@ -1337,10 +1377,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0glvkc2fl5j1df2q18b87bfgbwp8za8g53p8h5jkmqzrjh76m7dl";
+      sha256 = "09xdwiz33v1n6ygkz2bi564gsvrypfsg236aisrlnskwc403dx9i";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.0.1";
   };
   ronin-web-browser = {
     dependencies = [
@@ -1368,13 +1408,14 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14p1z2s20dkipb6rp2wyjc91dz6bjn5v8nv68m54my7p1vac05zk";
+      sha256 = "1pv018w05yx0qmxnygvr42aa7jixyjihnf1n54wh9zwqbwk110qh";
       type = "gem";
     };
-    version = "0.1.1";
+    version = "0.1.2";
   };
   ronin-web-session_cookie = {
     dependencies = [
+      "base64"
       "python-pickle"
       "rack-session"
       "ronin-support"
@@ -1383,10 +1424,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04nz75h0xvzzxz1iqqq2mf4jkzf0i69l8fwd68qfbp8f282rc1r6";
+      sha256 = "0vr5wkhls77a1vpy1lnzs3wickn3x6pv42wmdv1jhxz9r9qiwigp";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.1.1";
   };
   ronin-web-spider = {
     dependencies = [
@@ -1397,20 +1438,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yl1dd1dvh2gi476y356fgd9dg83480fm9s1pcvzkgdxc2a43lrw";
+      sha256 = "0cdv1ypqa6r3hpzmdw52lfp9i32yaxcsdjr6pjys3r8phvglgg3w";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   ronin-web-user_agents = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1shca7bsc09hag7ax3js9xszw71mnf1ywrf0l0pk40hfqmnnaxcl";
+      sha256 = "06y0l85qn0j6lvfmj9sfvbakbfjn0m3s78aghf03gk0p837r0711";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.1.1";
   };
   ronin-wordlists = {
     dependencies = [
@@ -1494,6 +1535,7 @@
   };
   sidekiq = {
     dependencies = [
+      "base64"
       "connection_pool"
       "logger"
       "rack"
@@ -1503,10 +1545,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05navs6f5904mqkrdmfafan448c5sn41aah2hb6rfbsn66a9rcjy";
+      sha256 = "19xm4s49hq0kpfbmvhnjskzmfjjxw5d5sm7350mh12gg3lp7220i";
       type = "gem";
     };
-    version = "7.3.7";
+    version = "7.3.9";
   };
   sinatra = {
     dependencies = [
@@ -1553,15 +1595,18 @@
     version = "0.3.0";
   };
   spidr = {
-    dependencies = [ "nokogiri" ];
+    dependencies = [
+      "base64"
+      "nokogiri"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ww7p3pdhmg56i5b3215grs5mrlgq5x53a5v8in8d9iinp40fhw";
+      sha256 = "1bj2ylgc96sl8r5bhxj9zbd0m3mmiz4sj06b8xmvj8li8ws0lpqj";
       type = "gem";
     };
-    version = "0.7.1";
+    version = "0.7.2";
   };
   sqlite3 = {
     dependencies = [ "mini_portile2" ];
@@ -1579,10 +1624,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cd1kdrf62p2ya3ia4rz49d5012bqinvqjmcgkakknswz0l1hkr0";
+      sha256 = "1j1mgvrgkxhadi6nb6pz1kcff7gsb5aivj1vfhsia4ssa5hj9adw";
       type = "gem";
     };
-    version = "3.1.2";
+    version = "3.1.5";
   };
   tdiff = {
     groups = [ "default" ];
@@ -1609,10 +1654,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "059v569b4wi53g7wx0rld3mixfkildvdgfyq8hcikn0gzfgim1rw";
+      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
       type = "gem";
     };
-    version = "2.5.0";
+    version = "2.6.0";
   };
   time = {
     dependencies = [ "date" ];
@@ -1640,10 +1685,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zxbxbgf33fxniycgqvgscad4jvil9pywwdg7q8bx5ym40lbdg0k";
+      sha256 = "109dh1xmsmvkg1pf3306svigh3m8kdmjqlznyk4bi2r4nws7hm6j";
       type = "gem";
     };
-    version = "0.14.1";
+    version = "0.15.2";
   };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
@@ -1735,9 +1780,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mi7b90hvc6nqv37q27df4i2m27yy56yfy2ki5073474a1h9hi89";
+      sha256 = "0ws6rpyj0y9iadjg1890dwnnbjfdbzxsv6r48zbj7f8yn5y0cbl4";
       type = "gem";
     };
-    version = "2.7.1";
+    version = "2.7.2";
   };
 }
