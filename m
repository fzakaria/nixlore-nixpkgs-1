From: "Ch1keen" <gihoong7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ronin: 2.0.5 -> 2.1.0
Date: Sun, 05 Jan 2025 13:20:23 +0000
Message-ID: <371132.patch.b3391c0bf4bb@nixpkgs.nixlore.dev>
In-Reply-To: <371132@nixpkgs.nixlore.dev>
References: <371132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371132/commits/b3391c0bf4bb86651f6d9e10285888f164a68e71
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ronin/Gemfile.lock |  441 +++++++---
 pkgs/tools/security/ronin/default.nix  |    1 +
 pkgs/tools/security/ronin/gemset.nix   | 1061 +++++++++++++++++++-----
 3 files changed, 1162 insertions(+), 341 deletions(-)

diff --git a/pkgs/tools/security/ronin/Gemfile.lock b/pkgs/tools/security/ronin/Gemfile.lock
index 4157e5994130..6877829aa857 100644
--- a/pkgs/tools/security/ronin/Gemfile.lock
+++ b/pkgs/tools/security/ronin/Gemfile.lock
@@ -1,165 +1,288 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    activemodel (7.1.0)
-      activesupport (= 7.1.0)
-    activerecord (7.1.0)
-      activemodel (= 7.1.0)
-      activesupport (= 7.1.0)
+    activemodel (7.2.2.1)
+      activesupport (= 7.2.2.1)
+    activerecord (7.2.2.1)
+      activemodel (= 7.2.2.1)
+      activesupport (= 7.2.2.1)
       timeout (>= 0.4.0)
-    activesupport (7.1.0)
+    activesupport (7.2.2.1)
       base64
+      benchmark (>= 0.3)
       bigdecimal
-      concurrent-ruby (~> 1.0, >= 1.0.2)
+      concurrent-ruby (~> 1.0, >= 1.3.1)
       connection_pool (>= 2.2.5)
       drb
       i18n (>= 1.6, < 2)
+      logger (>= 1.4.2)
       minitest (>= 5.1)
-      mutex_m
-      tzinfo (~> 2.0)
-    addressable (2.8.5)
-      public_suffix (>= 2.0.2, < 6.0)
-    async (2.6.4)
-      console (~> 1.10)
+      securerandom (>= 0.3)
+      tzinfo (~> 2.0, >= 2.0.5)
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    async (2.21.1)
+      console (~> 1.29)
       fiber-annotation
-      io-event (~> 1.1)
-      timers (~> 4.1)
-    async-io (1.36.0)
+      io-event (~> 1.6, >= 1.6.5)
+    async-dns (1.3.0)
+      async-io (~> 1.15)
+    async-http (0.86.0)
+      async (>= 2.10.2)
+      async-pool (~> 0.9)
+      io-endpoint (~> 0.14)
+      io-stream (~> 0.6)
+      metrics (~> 0.12)
+      protocol-http (~> 0.43)
+      protocol-http1 (>= 0.28.1)
+      protocol-http2 (~> 0.22)
+      traces (~> 0.10)
+    async-io (1.43.2)
       async
-    base64 (0.1.1)
-    bigdecimal (3.1.4)
-    chars (0.3.2)
-    combinatorics (0.4.4)
-    command_kit (0.4.0)
-    command_mapper (0.3.1)
-    concurrent-ruby (1.2.2)
+    async-pool (0.10.2)
+      async (>= 1.25)
+      traces
+    base64 (0.2.0)
+    benchmark (0.4.0)
+    bigdecimal (3.1.9)
+    chars (0.3.3)
+    combinatorics (0.5.0)
+    command_kit (0.6.0)
+    command_mapper (0.3.2)
+    concurrent-ruby (1.3.4)
     connection_pool (2.4.1)
-    console (1.23.2)
+    console (1.29.2)
       fiber-annotation
-      fiber-local
-    date (3.3.3)
-    domain_name (0.5.20190701)
-      unf (>= 0.0.5, < 1.0.0)
-    drb (2.1.1)
-      ruby2_keywords
+      fiber-local (~> 1.1)
+      json
+    date (3.4.1)
+    drb (2.2.1)
+    dry-configurable (1.2.0)
+      dry-core (~> 1.0, < 2)
+      zeitwerk (~> 2.6)
+    dry-core (1.1.0)
+      concurrent-ruby (~> 1.0)
+      logger
+      zeitwerk (~> 2.6)
+    dry-inflector (1.2.0)
+    dry-initializer (3.2.0)
+    dry-logic (1.6.0)
+      bigdecimal
+      concurrent-ruby (~> 1.0)
+      dry-core (~> 1.1)
+      zeitwerk (~> 2.6)
+    dry-schema (1.13.4)
+      concurrent-ruby (~> 1.0)
+      dry-configurable (~> 1.0, >= 1.0.1)
+      dry-core (~> 1.0, < 2)
+      dry-initializer (~> 3.0)
+      dry-logic (>= 1.4, < 2)
+      dry-types (>= 1.7, < 2)
+      zeitwerk (~> 2.6)
+    dry-struct (1.6.0)
+      dry-core (~> 1.0, < 2)
+      dry-types (>= 1.7, < 2)
+      ice_nine (~> 0.11)
+      zeitwerk (~> 2.6)
+    dry-types (1.7.2)
+      bigdecimal (~> 3.0)
+      concurrent-ruby (~> 1.0)
+      dry-core (~> 1.0)
+      dry-inflector (~> 1.0)
+      dry-logic (~> 1.4)
+      zeitwerk (~> 2.6)
+    dry-validation (1.10.0)
+      concurrent-ruby (~> 1.0)
+      dry-core (~> 1.0, < 2)
+      dry-initializer (~> 3.0)
+      dry-schema (>= 1.12, < 2)
+      zeitwerk (~> 2.6)
     fake_io (0.1.0)
+    ferrum (0.16)
+      addressable (~> 2.5)
+      base64 (~> 0.2)
+      concurrent-ruby (~> 1.1)
+      webrick (~> 1.7)
+      websocket-driver (~> 0.7)
     fiber-annotation (0.2.0)
-    fiber-local (1.0.0)
-    hexdump (1.0.0)
-    http-cookie (1.0.5)
-      domain_name (~> 0.5)
-    i18n (1.14.1)
+    fiber-local (1.1.0)
+      fiber-storage
+    fiber-storage (1.0.0)
+    hexdump (1.0.1)
+    i18n (1.14.6)
       concurrent-ruby (~> 1.0)
-    io-console (0.6.0)
-    io-event (1.3.2)
-    irb (1.8.1)
-      rdoc
-      reline (>= 0.3.8)
-    mechanize (2.9.1)
-      addressable (~> 2.8)
-      domain_name (~> 0.5, >= 0.5.20190701)
-      http-cookie (~> 1.0, >= 1.0.3)
-      mime-types (~> 3.0)
-      net-http-digest_auth (~> 1.4, >= 1.4.1)
-      net-http-persistent (>= 2.5.2, < 5.0.dev)
-      nokogiri (~> 1.11, >= 1.11.2)
-      rubyntlm (~> 0.6, >= 0.6.3)
-      webrick (~> 1.7)
-      webrobots (~> 0.1.2)
-    mime-types (3.5.1)
-      mime-types-data (~> 3.2015)
-    mime-types-data (3.2023.1003)
-    mini_portile2 (2.8.4)
-    minitest (5.20.0)
-    mustermann (3.0.0)
+    ice_nine (0.11.2)
+    io-console (0.8.0)
+    io-endpoint (0.14.0)
+    io-event (1.7.5)
+    io-stream (0.6.1)
+    irb (1.14.3)
+      rdoc (>= 4.0.0)
+      reline (>= 0.4.2)
+    json (2.9.1)
+    logger (1.6.4)
+    metrics (0.12.1)
+    mini_portile2 (2.8.8)
+    minitest (5.25.4)
+    multi_json (1.15.0)
+    mustermann (3.0.3)
       ruby2_keywords (~> 0.0.1)
-    mutex_m (0.1.2)
-    net-ftp (0.2.0)
+    net-ftp (0.3.8)
       net-protocol
       time
-    net-http-digest_auth (1.4.1)
-    net-http-persistent (4.0.2)
-      connection_pool (~> 2.2)
-    net-imap (0.4.1)
+    net-imap (0.5.5)
       date
       net-protocol
     net-pop (0.1.2)
       net-protocol
-    net-protocol (0.2.1)
+    net-protocol (0.2.2)
       timeout
-    net-smtp (0.4.0)
+    net-smtp (0.5.0)
       net-protocol
-    nokogiri (1.15.4)
+    nio4r (2.7.4)
+    nokogiri (1.18.1)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    nokogiri-diff (0.2.0)
+    nokogiri-diff (0.3.0)
       nokogiri (~> 1.5)
-      tdiff (~> 0.3, >= 0.3.2)
-    nokogiri-ext (0.1.0)
+      tdiff (~> 0.4)
+    nokogiri-ext (0.1.1)
       nokogiri (~> 1.0)
-    open_namespace (0.4.1)
-    psych (5.1.0)
+    open_namespace (0.4.2)
+    pagy (6.5.0)
+    protocol-hpack (1.5.1)
+    protocol-http (0.47.1)
+    protocol-http1 (0.28.1)
+      protocol-http (~> 0.22)
+    protocol-http2 (0.22.0)
+      protocol-hpack (~> 1.4)
+      protocol-http (~> 0.18)
+    psych (5.2.2)
+      date
       stringio
-    public_suffix (5.0.3)
-    racc (1.7.1)
-    rack (2.2.8)
-    rack-protection (3.1.0)
+    public_suffix (6.0.1)
+    puma (6.5.0)
+      nio4r (~> 2.0)
+    python-pickle (0.2.0)
+    racc (1.8.1)
+    rack (2.2.10)
+    rack-protection (3.2.0)
+      base64 (>= 0.1.0)
       rack (~> 2.2, >= 2.2.4)
+    rack-session (1.0.2)
+      rack (< 3)
     rack-user_agent (0.5.3)
       rack (>= 1.5)
       woothee (>= 1.0.0)
-    rdoc (6.5.0)
+    rdoc (6.10.0)
       psych (>= 4.0.0)
-    reline (0.3.9)
+    redis (5.3.0)
+      redis-client (>= 0.22.0)
+    redis-client (0.23.0)
+      connection_pool
+    redis-namespace (1.11.0)
+      redis (>= 4)
+    reline (0.6.0)
       io-console (~> 0.5)
-    ronin (2.0.5)
+    robots (0.10.1)
+    ronin (2.1.0)
       async-io (~> 1.0)
       open_namespace (~> 0.4)
+      ronin-app (~> 0.1)
       ronin-code-asm (~> 1.0)
       ronin-code-sql (~> 2.0)
-      ronin-core (~> 0.1, >= 0.1.2)
-      ronin-db (~> 0.1)
-      ronin-exploits (~> 1.0, >= 1.0.1)
-      ronin-fuzzer (~> 0.1)
-      ronin-payloads (~> 0.1, >= 0.1.1)
-      ronin-repos (~> 0.1)
-      ronin-support (~> 1.0, >= 1.0.3)
-      ronin-vulns (~> 0.1, >= 0.1.2)
-      ronin-web (~> 1.0, >= 1.0.1)
+      ronin-core (~> 0.2)
+      ronin-db (~> 0.2)
+      ronin-dns-proxy (~> 0.1)
+      ronin-exploits (~> 1.1)
+      ronin-fuzzer (~> 0.2)
+      ronin-listener (~> 0.1)
+      ronin-masscan (~> 0.1)
+      ronin-nmap (~> 0.1)
+      ronin-payloads (~> 0.2)
+      ronin-recon (~> 0.1)
+      ronin-repos (~> 0.2)
+      ronin-support (~> 1.1)
+      ronin-vulns (~> 0.2)
+      ronin-web (~> 2.0)
+      ronin-wordlists (~> 0.1)
       rouge (~> 3.0)
-      wordlist (~> 1.0, >= 1.0.3)
+      wordlist (~> 1.1)
+    ronin-app (0.1.0)
+      dry-schema (~> 1.0)
+      dry-struct (~> 1.0)
+      dry-validation (~> 1.0)
+      pagy (~> 6.2)
+      puma (~> 6.0)
+      redis (~> 5.0)
+      redis-namespace (~> 1.10)
+      ronin-core (~> 0.2)
+      ronin-db (~> 0.2)
+      ronin-db-activerecord (~> 0.2)
+      ronin-exploits (~> 1.1)
+      ronin-masscan (~> 0.1)
+      ronin-nmap (~> 0.1)
+      ronin-payloads (~> 0.2)
+      ronin-recon (~> 0.1)
+      ronin-repos (~> 0.2)
+      ronin-support (~> 1.1)
+      ronin-vulns (~> 0.2)
+      ronin-web-spider (~> 0.2)
+      sidekiq (~> 7.0)
+      sinatra (~> 3.0)
+      sinatra-contrib (~> 3.0)
+      sinatra-flash (~> 0.3)
     ronin-code-asm (1.0.0)
       ruby-yasm (~> 0.3)
     ronin-code-sql (2.1.0)
       ronin-support (~> 1.0)
-    ronin-core (0.1.2)
-      command_kit (~> 0.4)
+    ronin-core (0.2.0)
+      command_kit (~> 0.5)
       irb (~> 1.0)
       reline (~> 0.1)
-    ronin-db (0.1.2)
-      ronin-core (~> 0.1)
-      ronin-db-activerecord (~> 0.1)
+    ronin-db (0.2.0)
+      ronin-core (~> 0.2)
+      ronin-db-activerecord (~> 0.2)
       ronin-support (~> 1.0)
       sqlite3 (~> 1.0)
-    ronin-db-activerecord (0.1.2)
+    ronin-db-activerecord (0.2.0)
       activerecord (~> 7.0)
       uri-query_params (~> 0.6)
-    ronin-exploits (1.0.3)
+    ronin-dns-proxy (0.1.0)
+      async-dns (~> 1.0)
+      ronin-support (~> 1.0)
+    ronin-exploits (1.1.0)
       ronin-code-sql (~> 2.0)
-      ronin-core (~> 0.1)
+      ronin-core (~> 0.2)
       ronin-payloads (~> 0.1, >= 0.1.1)
       ronin-post_ex (~> 0.1)
       ronin-repos (~> 0.1)
       ronin-support (~> 1.0, >= 1.0.1)
       ronin-vulns (~> 0.1, >= 0.1.1)
       uri-query_params (~> 0.6)
-    ronin-fuzzer (0.1.0)
+    ronin-fuzzer (0.2.0)
       combinatorics (~> 0.4)
-      ronin-core (~> 0.1)
+      ronin-core (~> 0.2)
       ronin-support (~> 1.0)
-    ronin-payloads (0.1.4)
+    ronin-listener (0.1.0)
+      ronin-core (~> 0.2)
+      ronin-listener-dns (~> 0.1)
+      ronin-listener-http (~> 0.1)
+    ronin-listener-dns (0.1.0)
+      async-dns (~> 1.0)
+    ronin-listener-http (0.1.0)
+      async-http (~> 0.60)
+    ronin-masscan (0.1.0)
+      ronin-core (~> 0.2)
+      ronin-db (~> 0.2)
+      ruby-masscan (~> 0.1)
+    ronin-nmap (0.1.0)
+      ronin-core (~> 0.2)
+      ronin-db (~> 0.2)
+      ruby-nmap (~> 1.0)
+    ronin-payloads (0.2.0)
       ronin-code-asm (~> 1.0)
-      ronin-core (~> 0.1)
+      ronin-core (~> 0.2)
       ronin-post_ex (~> 0.1)
       ronin-repos (~> 0.1)
       ronin-support (~> 1.0)
@@ -167,69 +290,123 @@ GEM
       fake_io (~> 0.1)
       hexdump (~> 1.0)
       ronin-core (~> 0.1)
-    ronin-repos (0.1.1)
-      ronin-core (~> 0.1)
-    ronin-support (1.0.3)
+    ronin-recon (0.1.0)
+      async-dns (~> 1.0)
+      async-http (~> 0.60)
+      async-io (~> 1.0)
+      ronin-core (~> 0.2)
+      ronin-db (~> 0.2)
+      ronin-masscan (~> 0.1)
+      ronin-nmap (~> 0.1)
+      ronin-repos (~> 0.1)
+      ronin-support (~> 1.1)
+      ronin-web-spider (~> 0.2)
+      thread-local (~> 1.0)
+      wordlist (~> 1.0, >= 1.0.3)
+    ronin-repos (0.2.0)
+      ronin-core (~> 0.2)
+    ronin-support (1.1.0)
       addressable (~> 2.0)
       chars (~> 0.3, >= 0.3.2)
       combinatorics (~> 0.4)
       hexdump (~> 1.0)
       uri-query_params (~> 0.8)
-    ronin-vulns (0.1.4)
-      ronin-core (~> 0.1)
+    ronin-support-web (0.1.0.1)
+      nokogiri (~> 1.4)
+      nokogiri-ext (~> 0.1)
+      ronin-support (~> 1.1)
+      websocket (~> 1.2)
+    ronin-vulns (0.2.0)
+      ronin-core (~> 0.2)
+      ronin-db (~> 0.2)
       ronin-support (~> 1.0, >= 1.0.1)
-    ronin-web (1.0.2)
-      mechanize (~> 2.0)
+    ronin-web (2.0.0)
       nokogiri (~> 1.4)
       nokogiri-diff (~> 0.2)
-      nokogiri-ext (~> 0.1)
       open_namespace (~> 0.4)
-      ronin-core (~> 0.1)
-      ronin-support (~> 1.0)
+      robots (~> 0.10)
+      ronin-core (~> 0.2)
+      ronin-support (~> 1.1)
+      ronin-support-web (~> 0.1)
+      ronin-vulns (~> 0.2)
+      ronin-web-browser (~> 0.1)
       ronin-web-server (~> 0.1, >= 0.1.1)
-      ronin-web-spider (~> 0.1)
+      ronin-web-session_cookie (~> 0.1)
+      ronin-web-spider (~> 0.2)
       ronin-web-user_agents (~> 0.1)
+      wordlist (~> 1.0, >= 1.0.1)
+    ronin-web-browser (0.1.0)
+      ferrum (~> 0.13)
+      ronin-support (~> 1.0)
     ronin-web-server (0.1.1)
       rack (~> 2.2)
       rack-user_agent (~> 0.5)
       ronin-support (~> 1.0)
       sinatra (~> 3.0)
       webrick (~> 1.0)
-    ronin-web-spider (0.1.0)
+    ronin-web-session_cookie (0.1.0)
+      python-pickle (~> 0.1)
+      rack-session (~> 1.0)
+      ronin-support (~> 1.1)
+    ronin-web-spider (0.2.0)
       ronin-support (~> 1.0)
       spidr (~> 0.7)
     ronin-web-user_agents (0.1.0)
+    ronin-wordlists (0.1.0)
+      ronin-core (~> 0.2)
+      wordlist (~> 1.1)
     rouge (3.30.0)
-    ruby-yasm (0.3.0)
+    ruby-masscan (0.3.0)
+      command_mapper (~> 0.1)
+    ruby-nmap (1.0.3)
+      command_mapper (~> 0.3)
+      nokogiri (~> 1.3)
+    ruby-yasm (0.3.1)
       command_mapper (~> 0.1)
     ruby2_keywords (0.0.5)
-    rubyntlm (0.6.3)
-    sinatra (3.1.0)
+    securerandom (0.4.1)
+    sidekiq (7.3.7)
+      connection_pool (>= 2.3.0)
+      logger
+      rack (>= 2.2.4)
+      redis-client (>= 0.22.2)
+    sinatra (3.2.0)
       mustermann (~> 3.0)
       rack (~> 2.2, >= 2.2.4)
-      rack-protection (= 3.1.0)
+      rack-protection (= 3.2.0)
+      tilt (~> 2.0)
+    sinatra-contrib (3.2.0)
+      multi_json (>= 0.0.2)
+      mustermann (~> 3.0)
+      rack-protection (= 3.2.0)
+      sinatra (= 3.2.0)
       tilt (~> 2.0)
-    spidr (0.7.0)
+    sinatra-flash (0.3.0)
+      sinatra (>= 1.0.0)
+    spidr (0.7.1)
       nokogiri (~> 1.3)
-    sqlite3 (1.6.6)
+    sqlite3 (1.7.3)
       mini_portile2 (~> 2.8.0)
-    stringio (3.0.8)
-    tdiff (0.3.4)
-    tilt (2.3.0)
-    time (0.2.2)
+    stringio (3.1.2)
+    tdiff (0.4.0)
+    thread-local (1.1.0)
+    tilt (2.5.0)
+    time (0.4.1)
       date
-    timeout (0.4.0)
-    timers (4.3.5)
+    timeout (0.4.3)
+    traces (0.14.1)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
-    unf (0.1.4)
-      unf_ext
-    unf_ext (0.0.8.2)
-    uri-query_params (0.8.1)
-    webrick (1.8.1)
-    webrobots (0.1.2)
+    uri-query_params (0.8.2)
+    webrick (1.9.1)
+    websocket (1.2.11)
+    websocket-driver (0.7.7)
+      base64
+      websocket-extensions (>= 0.1.0)
+    websocket-extensions (0.1.5)
     woothee (1.13.0)
-    wordlist (1.1.0)
+    wordlist (1.1.1)
+    zeitwerk (2.7.1)
 
 PLATFORMS
   ruby
@@ -242,4 +419,4 @@ DEPENDENCIES
   ronin
 
 BUNDLED WITH
-   2.3.26
+   2.5.16
diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
index b5ed99317296..d5a3a0080bda 100644
--- a/pkgs/tools/security/ronin/default.nix
+++ b/pkgs/tools/security/ronin/default.nix
@@ -8,6 +8,7 @@
 
 bundlerEnv {
   name = "ronin";
+  version = "2.1.0";
   gemdir = ./.;
 
   gemConfig = defaultGemConfig // {
diff --git a/pkgs/tools/security/ronin/gemset.nix b/pkgs/tools/security/ronin/gemset.nix
index 6faaeb3b8249..9c659d5efd54 100644
--- a/pkgs/tools/security/ronin/gemset.nix
+++ b/pkgs/tools/security/ronin/gemset.nix
@@ -5,10 +5,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01jrk2i6vp8jcll65d03mqmp1ibxa0ip7bdg5157fkm5syblzsqw";
+      sha256 = "1bzxvccj8349slymls7navb5y14anglkkasphcd6gi72kqgqd643";
       type = "gem";
     };
-    version = "7.1.0";
+    version = "7.2.2.1";
   };
   activerecord = {
     dependencies = [
@@ -20,31 +20,33 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lpcbgqbrb3yfk3i66mnxa5i36r0ig9dwzksjbm15i30rndr27p5";
+      sha256 = "1fgscw775wj4l7f5pj274a984paz23zy0111giqkhl9dqdqiz8vr";
       type = "gem";
     };
-    version = "7.1.0";
+    version = "7.2.2.1";
   };
   activesupport = {
     dependencies = [
       "base64"
+      "benchmark"
       "bigdecimal"
       "concurrent-ruby"
       "connection_pool"
       "drb"
       "i18n"
+      "logger"
       "minitest"
-      "mutex_m"
+      "securerandom"
       "tzinfo"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xpwx7hw7mgmjk3w3g8bkz5jfapixhgn3ihly0xkpyvgp1shp8h1";
+      sha256 = "1xa7hr4gp2p86ly6n1j2skyx8pfg6yi621kmnh7zhxr9m7wcnaw4";
       type = "gem";
     };
-    version = "7.1.0";
+    version = "7.2.2.1";
   };
   addressable = {
     dependencies = [ "public_suffix" ];
@@ -52,26 +54,57 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05r1fwy487klqkya7vzia8hnklcxy4vr92m9dmni3prfwk6zpw33";
+      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
       type = "gem";
     };
-    version = "2.8.5";
+    version = "2.8.7";
   };
   async = {
     dependencies = [
       "console"
       "fiber-annotation"
       "io-event"
-      "timers"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ng89h9s4wwpncyqbkm9n26swp4q45dkvqsb2fpmkan32zn48ji";
+      sha256 = "17aq671gzxsv1irmqjcj7p7vm4jpmy74hw2x1f3r7i71xnfgcq2x";
       type = "gem";
     };
-    version = "2.6.4";
+    version = "2.21.1";
+  };
+  async-dns = {
+    dependencies = [ "async-io" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1czw1dcz18yx0piqjamf2x0h2zbqzh0r4h6g0mn515rkxsz6z67z";
+      type = "gem";
+    };
+    version = "1.3.0";
+  };
+  async-http = {
+    dependencies = [
+      "async"
+      "async-pool"
+      "io-endpoint"
+      "io-stream"
+      "metrics"
+      "protocol-http"
+      "protocol-http1"
+      "protocol-http2"
+      "traces"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0c2dfbpfyhjd12dypd5sv8sfdr3j75abvc9lnyp0q5jqzprz76sd";
+      type = "gem";
+    };
+    version = "0.86.0";
   };
   async-io = {
     dependencies = [ "async" ];
@@ -79,80 +112,104 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11lgd7276rgy651zwbzvbsz8q0k09ljgngyhsppy7kvkjzj25n58";
+      sha256 = "1isyrpbsnp00kh38jjqzk933zx48xyvpr2mzk3lsybvs885aybl9";
+      type = "gem";
+    };
+    version = "1.43.2";
+  };
+  async-pool = {
+    dependencies = [
+      "async"
+      "traces"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1b1miyfdj2rm7f5br0ibrm27zqp984nhnqc600xg48xdqr7b5rr6";
       type = "gem";
     };
-    version = "1.36.0";
+    version = "0.10.2";
   };
   base64 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cydk9p2cv25qysm0sn2pb97fcpz1isa7n3c8xm1gd99li8x6x8c";
+      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
       type = "gem";
     };
-    version = "0.1.1";
+    version = "0.2.0";
+  };
+  benchmark = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jl71qcgamm96dzyqk695j24qszhcc7liw74qc83fpjljp2gh4hg";
+      type = "gem";
+    };
+    version = "0.4.0";
   };
   bigdecimal = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07y615s8yldk3k13lmkhpk1k190lcqvmxmnjwgh4bzjan9xrc36y";
+      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
       type = "gem";
     };
-    version = "3.1.4";
+    version = "3.1.9";
   };
   chars = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18lgsszrrh3xnaym2jdz7g5gm7c8hv5faj7zyrm1ws9l107jrhr5";
+      sha256 = "1vmpki1q4glglfp25flb2i6qy6jj80438z5x4rdqrcvvm869w8sd";
       type = "gem";
     };
-    version = "0.3.2";
+    version = "0.3.3";
   };
   combinatorics = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sf0pj29xzriwsqv607iwzs76piac6kygqxpg0i59qwx029100fw";
+      sha256 = "0bwkk3hw3ll585y4558zy8ahbc1049ylc3321sjvlhm2lvha7717";
       type = "gem";
     };
-    version = "0.4.4";
+    version = "0.5.0";
   };
   command_kit = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "179mlrnzj56ghviyvvwk0kdfyvr050yk4jj4nwb78izlbxw1wl1m";
+      sha256 = "147s9bc97k2pkh9pbzidwi4mgy47zw8djh8044f5fkzfbb7jjzz5";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.6.0";
   };
   command_mapper = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v363y9g7zxfx2y7p50hdvxj6c0a8mfh30wac2rm3ibldspcjmn1";
+      sha256 = "08x2c5vfhljcws535mdlqfqxf3qmpgvw69hjgb6bg0k7ybddmyhn";
       type = "gem";
     };
-    version = "0.3.1";
+    version = "0.3.2";
   };
   concurrent-ruby = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0krcwb6mn0iklajwngwsg850nk8k9b35dhmc2qkbdqvmifdi2y9q";
+      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.4";
   };
   connection_pool = {
     groups = [ "default" ];
@@ -168,47 +225,171 @@
     dependencies = [
       "fiber-annotation"
       "fiber-local"
+      "json"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "150wdj94qg8c95b9v1g7ak5a9g159wxfanclpihrz9p9qbv1ga0w";
+      sha256 = "1mkwwz5ry6hbn328fb3myr86zsc6lg0f7w1dlbfmjw043ddbgndg";
       type = "gem";
     };
-    version = "1.23.2";
+    version = "1.29.2";
   };
   date = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03skfikihpx37rc27vr3hwrb057gxnmdzxhmzd4bf4jpkl0r55w1";
+      sha256 = "0kz6mc4b9m49iaans6cbx031j9y7ldghpi5fzsdh0n3ixwa8w9mz";
       type = "gem";
     };
-    version = "3.3.3";
+    version = "3.4.1";
   };
-  domain_name = {
-    dependencies = [ "unf" ];
+  drb = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lcqjsmixjp52bnlgzh4lg9ppsk52x9hpwdjd53k8jnbah2602h0";
+      sha256 = "0h5kbj9hvg5hb3c7l425zpds0vb42phvln2knab8nmazg2zp5m79";
       type = "gem";
     };
-    version = "0.5.20190701";
+    version = "2.2.1";
   };
-  drb = {
-    dependencies = [ "ruby2_keywords" ];
+  dry-configurable = {
+    dependencies = [
+      "dry-core"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yp4psw39zj7iydrk8fjlb29rlv3fhq2fap6dn83z1cnbcpnwfrx";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  dry-core = {
+    dependencies = [
+      "concurrent-ruby"
+      "logger"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15di39ssfkwigyyqla65n4x6cfhgwa4cv8j5lmyrlr07jwd840q9";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  dry-inflector = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h9c2qiam82y3caapa2x157j1lkk9954hrjg3p22hxcsk8fli3vb";
+      sha256 = "0blgyg9l4gpzhb7rs9hqq9j7br80ngiigjp2ayp78w6m1ysx1x92";
       type = "gem";
     };
-    version = "2.1.1";
+    version = "1.2.0";
+  };
+  dry-initializer = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1qy4cv0j0ahabprdbp02nc3r1606jd5dp90lzqg0mp0jz6c9gm9p";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  dry-logic = {
+    dependencies = [
+      "bigdecimal"
+      "concurrent-ruby"
+      "dry-core"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18nf8mbnhgvkw34drj7nmvpx2afmyl2nyzncn3wl3z4h1yyfsvys";
+      type = "gem";
+    };
+    version = "1.6.0";
+  };
+  dry-schema = {
+    dependencies = [
+      "concurrent-ruby"
+      "dry-configurable"
+      "dry-core"
+      "dry-initializer"
+      "dry-logic"
+      "dry-types"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ahx9fam9lq31pl9iszw5k18xvyfaqfdk9mlgqs2shdyw16n9sya";
+      type = "gem";
+    };
+    version = "1.13.4";
+  };
+  dry-struct = {
+    dependencies = [
+      "dry-core"
+      "dry-types"
+      "ice_nine"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1rnlgn4wif0dvkvi10xwh1vd1q6mp35q6a7lwva0zmbc79dh4drp";
+      type = "gem";
+    };
+    version = "1.6.0";
+  };
+  dry-types = {
+    dependencies = [
+      "bigdecimal"
+      "concurrent-ruby"
+      "dry-core"
+      "dry-inflector"
+      "dry-logic"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sn4n13jj8x27n07yv2s7zp0c5cdlwsbh21laqm5f7ikhp10y67z";
+      type = "gem";
+    };
+    version = "1.7.2";
+  };
+  dry-validation = {
+    dependencies = [
+      "concurrent-ruby"
+      "dry-core"
+      "dry-initializer"
+      "dry-schema"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1b7aik6bmnpi956qfigkidi5wd5c8xw3wgghah7mfwlpc9szsaim";
+      type = "gem";
+    };
+    version = "1.10.0";
   };
   fake_io = {
     groups = [ "default" ];
@@ -220,6 +401,23 @@
     };
     version = "0.1.0";
   };
+  ferrum = {
+    dependencies = [
+      "addressable"
+      "base64"
+      "concurrent-ruby"
+      "webrick"
+      "websocket-driver"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lwdra73yxinx9c2gffq5b7778b4dpfpwnw46ds7wshk4j2z7rnf";
+      type = "gem";
+    };
+    version = "0.16";
+  };
   fiber-annotation = {
     groups = [ "default" ];
     platforms = [ ];
@@ -231,35 +429,35 @@
     version = "0.2.0";
   };
   fiber-local = {
+    dependencies = [ "fiber-storage" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vrxxb09fc7aicb9zb0pmn5akggjy21dmxkdl3w949y4q05rldr9";
+      sha256 = "01lz929qf3xa90vra1ai1kh059kf2c8xarfy6xbv1f8g457zk1f8";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.1.0";
   };
-  hexdump = {
+  fiber-storage = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1787w456yzmy4c13ray228n89a5wz6p6k3ibssjvy955qlr44b7g";
+      sha256 = "0zxblmxwdpj3587wji5325y53gjdcmzxzm6126dyg58b3qzk42mq";
       type = "gem";
     };
     version = "1.0.0";
   };
-  http-cookie = {
-    dependencies = [ "domain_name" ];
+  hexdump = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13rilvlv8kwbzqfb644qp6hrbsj82cbqmnzcvqip1p6vqx36sxbk";
+      sha256 = "1wvi685igjmi00b7pmjpxnki5gwgzxn71qxhycbivbqy9vj86jvk";
       type = "gem";
     };
-    version = "1.0.5";
+    version = "1.0.1";
   };
   i18n = {
     dependencies = [ "concurrent-ruby" ];
@@ -267,163 +465,159 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qaamqsh5f3szhcakkak8ikxlzxqnv49n2p7504hcz2l0f4nj0wx";
+      sha256 = "0k31wcgnvcvd14snz0pfqj976zv6drfsnq6x8acz10fiyms9l8nw";
+      type = "gem";
+    };
+    version = "1.14.6";
+  };
+  ice_nine = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nv35qg1rps9fsis28hz2cq2fx1i96795f91q4nmkm934xynll2x";
       type = "gem";
     };
-    version = "1.14.1";
+    version = "0.11.2";
   };
   io-console = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dikardh14c72gd9ypwh8dim41wvqmzfzf35mincaj5yals9m7ff";
+      sha256 = "18pgvl7lfjpichdfh1g50rpz0zpaqrpr52ybn9liv1v9pjn9ysnd";
       type = "gem";
     };
-    version = "0.6.0";
+    version = "0.8.0";
   };
-  io-event = {
+  io-endpoint = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m2x5m2m8fa83p5890byf46qb4s1073vn3z6gan9jmbq2a5w0iy8";
+      sha256 = "0damgyz4pxw64isv7lwvsxa4vcbybnr8wh3g5147z8hsxwsm4xai";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "0.14.0";
   };
-  irb = {
-    dependencies = [
-      "rdoc"
-      "reline"
-    ];
+  io-event = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17p6arsklbzh2hvwwr8i4cfrpa7vhk8q88fhickhwmn7m80lxdw7";
+      sha256 = "1s2ja3x17ffakc5iq56js0bp0wrqdvyhcbz5a9m3nnzks06wkywr";
       type = "gem";
     };
-    version = "1.8.1";
+    version = "1.7.5";
   };
-  mechanize = {
-    dependencies = [
-      "addressable"
-      "domain_name"
-      "http-cookie"
-      "mime-types"
-      "net-http-digest_auth"
-      "net-http-persistent"
-      "nokogiri"
-      "rubyntlm"
-      "webrick"
-      "webrobots"
-    ];
+  io-stream = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08lcl3qwgi8r3q0hm5ysmj7j5xqb289kqrd15w09anirj36jc80z";
+      sha256 = "0vz9sad4kmgby53hn8jh31a462m9mkln7lxhk972dz9d870z0825";
       type = "gem";
     };
-    version = "2.9.1";
+    version = "0.6.1";
   };
-  mime-types = {
-    dependencies = [ "mime-types-data" ];
+  irb = {
+    dependencies = [
+      "rdoc"
+      "reline"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q8d881k1b3rbsfcdi3fx0b5vpdr5wcrhn88r2d9j7zjdkxp5mw5";
+      sha256 = "0lh71mn0mszffwvxgiwlp1zyr38kw8d9iqsvbk7fk2j3y7rg2my4";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "1.14.3";
   };
-  mime-types-data = {
+  json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yjv0apysnrhbc70ralinfpcqn9382lxr643swp7a5sdwpa9cyqg";
+      sha256 = "048danb0x10mpch6mf88mky35zjn6wk4hpbqq68ssbq58i3fzgfj";
       type = "gem";
     };
-    version = "3.2023.1003";
+    version = "2.9.1";
   };
-  mini_portile2 = {
+  logger = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02mj8mpd6ck5gpcnsimx5brzggw5h5mmmpq2djdypfq16wcw82qq";
+      sha256 = "1rrf3y8j3fjjmn74d2i3l85pjm7yhvl8xgz7684hac92j8fbj9xn";
       type = "gem";
     };
-    version = "2.8.4";
+    version = "1.6.4";
   };
-  minitest = {
+  metrics = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bkmfi9mb49m0fkdhl2g38i3xxa02d411gg0m8x0gvbwfmmg5ym3";
+      sha256 = "1762zjanzjzr7jwig2arpj4h09ylhspipp9blx4pb9cjvgm8xv22";
       type = "gem";
     };
-    version = "5.20.0";
+    version = "0.12.1";
   };
-  mustermann = {
-    dependencies = [ "ruby2_keywords" ];
+  mini_portile2 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rwbq20s2gdh8dljjsgj5s6wqqfmnbclhvv2c2608brv7jm6jdbd";
+      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "2.8.8";
   };
-  mutex_m = {
+  minitest = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pkxnp7p44kvs460bbbgjarr7xy1j8kjjmhwkg1kypj9wgmwb6qa";
+      sha256 = "0izrg03wn2yj3gd76ck7ifbm9h2kgy8kpg4fk06ckpy4bbicmwlw";
       type = "gem";
     };
-    version = "0.1.2";
+    version = "5.25.4";
   };
-  net-ftp = {
-    dependencies = [
-      "net-protocol"
-      "time"
-    ];
+  multi_json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bqy9xg5225x102873j1qqq1bvnwfbi8lnf4357mpq6wimnw9pf9";
+      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "1.15.0";
   };
-  net-http-digest_auth = {
+  mustermann = {
+    dependencies = [ "ruby2_keywords" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nq859b0gh2vjhvl1qh1zrk09pc7p54r9i6nnn6sb06iv07db2jb";
+      sha256 = "123ycmq6pkivv29bqbv79jv2cs04xakzd0fz1lalgvfs5nxfky6i";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "3.0.3";
   };
-  net-http-persistent = {
-    dependencies = [ "connection_pool" ];
+  net-ftp = {
+    dependencies = [
+      "net-protocol"
+      "time"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i1as2lgnw7b4jid0gw5glv5hnxz36nmfsbr9rmxbcap72ijgy03";
+      sha256 = "0kw7g0j35fla8438s90m72b3xr0mqnpgm910qcwrgnvyg903xmi8";
       type = "gem";
     };
-    version = "4.0.2";
+    version = "0.3.8";
   };
   net-imap = {
     dependencies = [
@@ -434,10 +628,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d0r31b79appz95dd63wmasly1qjz3hn58ffxw6ix4mqk49jcbq2";
+      sha256 = "0ak8w6ypw4lba1y1mdmqwvkrh84ps6h9kd7hn029h9k85j9sirmb";
       type = "gem";
     };
-    version = "0.4.1";
+    version = "0.5.5";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -456,10 +650,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dxckrlw4q1lcn3qg4mimmjazmg9bma5gllv72f8js3p36fb3b91";
+      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
       type = "gem";
     };
-    version = "0.2.1";
+    version = "0.2.2";
   };
   net-smtp = {
     dependencies = [ "net-protocol" ];
@@ -467,10 +661,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rx3758w0bmbr21s2nsc6llflsrnp50fwdnly3ixra4v53gbhzid";
+      sha256 = "0amlhz8fhnjfmsiqcjajip57ici2xhw089x7zqyhpk51drg43h2z";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.5.0";
+  };
+  nio4r = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a9www524fl1ykspznz54i0phfqya4x45hqaz67in9dvw1lfwpfr";
+      type = "gem";
+    };
+    version = "2.7.4";
   };
   nokogiri = {
     dependencies = [
@@ -481,10 +685,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k9w2z0953mnjrsji74cshqqp08q7m1r6zhadw1w0g34xzjh3a74";
+      sha256 = "0xc4qs4izky1zgafabzykbxk8lc4dq6aivgxmfv3ciy3jrzbw66z";
       type = "gem";
     };
-    version = "1.15.4";
+    version = "1.18.1";
   };
   nokogiri-diff = {
     dependencies = [
@@ -495,10 +699,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0njr1s42war0bj1axb2psjvk49l74a8wzr799wckqqdcb6n51lc1";
+      sha256 = "1x96g7zbfiqac3h2prhaz0zz8xbryapdbxpsra3019a2q29ac3yj";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.3.0";
   };
   nokogiri-ext = {
     dependencies = [ "nokogiri" ];
@@ -506,72 +710,165 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y1yflr1989vfy46lxhvs5njlskwiv08akkjybnh8n0cdqms4lhs";
+      sha256 = "03jgdkdmh5ny9c49l18ls9cr8rwwlff3vfawqg2s7cwzpndn7lk9";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.1.1";
   };
   open_namespace = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11j392gl62ibhkidjrjfnb3sygmqmvsc7zd5bhmnigd65x5gs310";
+      sha256 = "0k7093vbkf4mgppjz2r7pk7w3gcpmmzm4a6l8q2aa1fks4bvqhxl";
       type = "gem";
     };
-    version = "0.4.1";
+    version = "0.4.2";
+  };
+  pagy = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01qsxw0686k0987yybqb2z2blrb6sxpszp8dhanbnynnkgkih91v";
+      type = "gem";
+    };
+    version = "6.5.0";
+  };
+  protocol-hpack = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14ddqg5mcs9ysd1hdzkm5pwil0660vrxcxsn576s3387p0wa5v3g";
+      type = "gem";
+    };
+    version = "1.5.1";
+  };
+  protocol-http = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05rzzf5minb77ahj2cjkkqbsh7a686b678xvn16d2kxn22rq9w5a";
+      type = "gem";
+    };
+    version = "0.47.1";
+  };
+  protocol-http1 = {
+    dependencies = [ "protocol-http" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ijjp4jn7wbwcvms1gra4pdp4zm1cngy22pgb81ch68wy95p85jc";
+      type = "gem";
+    };
+    version = "0.28.1";
+  };
+  protocol-http2 = {
+    dependencies = [
+      "protocol-hpack"
+      "protocol-http"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "04q5m5sbrqm92dsdhlris0p93pjd007hg7kf4dmfrr79r9rr8fla";
+      type = "gem";
+    };
+    version = "0.22.0";
   };
   psych = {
-    dependencies = [ "stringio" ];
+    dependencies = [
+      "date"
+      "stringio"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1msambb54r3d1sg6smyj4k2pj9h9lz8jq4jamip7ivcyv32a85vz";
+      sha256 = "1aq6k7zw1pi022q4ilpfn78l1gka17kn9krqdh45is6khmy4gad4";
       type = "gem";
     };
-    version = "5.1.0";
+    version = "5.2.2";
   };
   public_suffix = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n9j7mczl15r3kwqrah09cxj8hxdfawiqxa60kga2bmxl9flfz9k";
+      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
+      type = "gem";
+    };
+    version = "6.0.1";
+  };
+  puma = {
+    dependencies = [ "nio4r" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wl9q4fl8gvhwdpfxghx6jdqi4508287pcgiwi96sdbzmdfbglcl";
       type = "gem";
     };
-    version = "5.0.3";
+    version = "6.5.0";
+  };
+  python-pickle = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nk6wylwn5l8cx4m01z41c9ib6fnf7hlki0p9srwqdm1zs0ifsjf";
+      type = "gem";
+    };
+    version = "0.2.0";
   };
   racc = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11v3l46mwnlzlc371wr3x6yylpgafgwdf0q7hc7c1lzx6r414r5g";
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "1.8.1";
   };
   rack = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15rdwbyk71c9nxvd527bvb8jxkcys8r3dj3vqra5b3sa63qs30vv";
+      sha256 = "0ax778fsfvlhj7c11n0d1wdcb8bxvkb190a9lha5d91biwzyx9g4";
       type = "gem";
     };
-    version = "2.2.8";
+    version = "2.2.10";
   };
   rack-protection = {
+    dependencies = [
+      "base64"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zzvivmdb4dkscc58i3gmcyrnypynsjwp6xgc4ylarlhqmzvlx1w";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  rack-session = {
     dependencies = [ "rack" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xsz78hccgza144n37bfisdkzpr2c8m0xl6rnlzgxdbsm1zrkg7r";
+      sha256 = "0xhxhlsz6shh8nm44jsmd9276zcnyzii364vhcvf0k8b8bjia8d0";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "1.0.2";
   };
   rack-user_agent = {
     dependencies = [
@@ -593,37 +890,87 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05r2cxscapr9saqjw8dlp89as7jvc2mlz1h5kssrmkbz105qmfcm";
+      sha256 = "1niyzaiwz155nhardgxiin44j1wnrsp73pwwl8xxzj9si0hm0rnv";
+      type = "gem";
+    };
+    version = "6.10.0";
+  };
+  redis = {
+    dependencies = [ "redis-client" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cbjvb61kx2p1mjg2z55mw80760h6d8dnxszqkq8g4c8mv2i1y3b";
+      type = "gem";
+    };
+    version = "5.3.0";
+  };
+  redis-client = {
+    dependencies = [ "connection_pool" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0k0qbbxxzinffqmsvgw5avqbpzpwip0p2qyh98c872xhl578i0qz";
+      type = "gem";
+    };
+    version = "0.23.0";
+  };
+  redis-namespace = {
+    dependencies = [ "redis" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0f92i9cwlp6xj6fyn7qn4qsaqvxfw4wqvayll7gbd26qnai1l6p9";
+      type = "gem";
+    };
+    version = "1.11.0";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lirwlw59apc8m1wjk85y2xidiv0fkxjn6f7p84yqmmyvish6qjp";
       type = "gem";
     };
-    version = "6.5.0";
+    version = "0.6.0";
   };
-  reline = {
-    dependencies = [ "io-console" ];
+  robots = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0187pj9k7d8kdvzjk6r6mf7z7wy18saxxhn7x7pqc840w6h4s0ja";
+      sha256 = "141gvihcr2c0dpzl3dqyh8kqc9121prfdql2iamaaw0mf9qs3njs";
       type = "gem";
     };
-    version = "0.3.9";
+    version = "0.10.1";
   };
   ronin = {
     dependencies = [
       "async-io"
       "open_namespace"
+      "ronin-app"
       "ronin-code-asm"
       "ronin-code-sql"
       "ronin-core"
       "ronin-db"
+      "ronin-dns-proxy"
       "ronin-exploits"
       "ronin-fuzzer"
+      "ronin-listener"
+      "ronin-masscan"
+      "ronin-nmap"
       "ronin-payloads"
+      "ronin-recon"
       "ronin-repos"
       "ronin-support"
       "ronin-vulns"
       "ronin-web"
+      "ronin-wordlists"
       "rouge"
       "wordlist"
     ];
@@ -631,10 +978,45 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v1v1xb2brgajhh1w38qs4lhnmgygymh1q0q63xpwq32w7a5k7s3";
+      sha256 = "1x2wjhzm6zqbasfilwmpj16398ysmh2yy9v60863jwmb041bfrdw";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  ronin-app = {
+    dependencies = [
+      "dry-schema"
+      "dry-struct"
+      "dry-validation"
+      "pagy"
+      "puma"
+      "redis"
+      "redis-namespace"
+      "ronin-core"
+      "ronin-db"
+      "ronin-db-activerecord"
+      "ronin-exploits"
+      "ronin-masscan"
+      "ronin-nmap"
+      "ronin-payloads"
+      "ronin-recon"
+      "ronin-repos"
+      "ronin-support"
+      "ronin-vulns"
+      "ronin-web-spider"
+      "sidekiq"
+      "sinatra"
+      "sinatra-contrib"
+      "sinatra-flash"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1d5lrc0wq8vvxcl7gp78h6yk3j3hb1rspn94w5mmk4n79xm2cy3i";
       type = "gem";
     };
-    version = "2.0.5";
+    version = "0.1.0";
   };
   ronin-code-asm = {
     dependencies = [ "ruby-yasm" ];
@@ -668,10 +1050,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s2hndkdh4pw6xppq4jqn30fk2b26gk08yym5gavlzkcg5k17vvd";
+      sha256 = "0v4k4acqaz9sb052bd8x45m9j82d6z0bvqzdav44x2r5fy7dyadx";
       type = "gem";
     };
-    version = "0.1.2";
+    version = "0.2.0";
   };
   ronin-db = {
     dependencies = [
@@ -684,10 +1066,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fiqdk1rnqk86icx27z531yc1qjs2n41nw9p361980wg0j8b4hsj";
+      sha256 = "109bal7b6shghwcshjzcbpxfr5nkx49i1cf0pj5hxf9b9z98zlk8";
       type = "gem";
     };
-    version = "0.1.2";
+    version = "0.2.0";
   };
   ronin-db-activerecord = {
     dependencies = [
@@ -698,10 +1080,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0igw9syk4psdmijji0cx1dhrv76r1abji8fzdndnrn5h819b2fm3";
+      sha256 = "16y5b9a0m808snwhjs6iddxa2380r1l11yspblvxzy1b3srvx1ha";
       type = "gem";
     };
-    version = "0.1.2";
+    version = "0.2.0";
+  };
+  ronin-dns-proxy = {
+    dependencies = [
+      "async-dns"
+      "ronin-support"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lnmbb6cc2j8id1rprjlh2jynarq682mdq42bklcp203wvvifanq";
+      type = "gem";
+    };
+    version = "0.1.0";
   };
   ronin-exploits = {
     dependencies = [
@@ -718,10 +1114,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g2ilmmn6vccjn1i72wyakvjlh0b1qrgnw2nshl9f50j7yj93xpn";
+      sha256 = "0yqqv1ssa08aryvzwyg9s18m2mgvxc0j8cjmh6v6iyyvnk79z1l0";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "1.1.0";
   };
   ronin-fuzzer = {
     dependencies = [
@@ -733,7 +1129,74 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19sc4kk6lwpq6fd23dmji0vf4mjkf1z5pjq4wp0xs2cby2fzld5p";
+      sha256 = "1ikvyy7xa1z9p4ww7fgxzn0kqv2knz1c5nb9hhk5k47j4rrlxlky";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  ronin-listener = {
+    dependencies = [
+      "ronin-core"
+      "ronin-listener-dns"
+      "ronin-listener-http"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0iashm02jlfk1w0v9y03r595jb1v2mh4raa6mcvdz2gsjvpngd4a";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
+  ronin-listener-dns = {
+    dependencies = [ "async-dns" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nh990mykhjrpnzqnypgm6csrhb8xkvd1r2m7skx67jdyyh42b5w";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
+  ronin-listener-http = {
+    dependencies = [ "async-http" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nqg61n1ladrg9cfwb1w8l9i14020crhpxnjqhc36zwmshi28rz2";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
+  ronin-masscan = {
+    dependencies = [
+      "ronin-core"
+      "ronin-db"
+      "ruby-masscan"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03r27dhsr9wmh8060imqn9l57fl1gwjyxi9r4rhxxlsl9bgnisjc";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
+  ronin-nmap = {
+    dependencies = [
+      "ronin-core"
+      "ronin-db"
+      "ruby-nmap"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wgy4wywmbcjgc41v0xwqas1063gi12j791yqzwnz7h5wsmf69c3";
       type = "gem";
     };
     version = "0.1.0";
@@ -750,10 +1213,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gsgbw90xmwwnpc8i873wwgia56hcjkhlyjpxl7s4yvd7ml7pj0f";
+      sha256 = "16002162x9rgzxqxfgpk1xgf8in1hf7n56w2zyq32mpbpnn4agsv";
       type = "gem";
     };
-    version = "0.1.4";
+    version = "0.2.0";
   };
   ronin-post_ex = {
     dependencies = [
@@ -770,16 +1233,40 @@
     };
     version = "0.1.0";
   };
+  ronin-recon = {
+    dependencies = [
+      "async-dns"
+      "async-http"
+      "async-io"
+      "ronin-core"
+      "ronin-db"
+      "ronin-masscan"
+      "ronin-nmap"
+      "ronin-repos"
+      "ronin-support"
+      "ronin-web-spider"
+      "thread-local"
+      "wordlist"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "11fqjhl3dckwz9rm9zff2kwf38026799sq6d89cnwajr6pwz6ffh";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
   ronin-repos = {
     dependencies = [ "ronin-core" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c453qw7xr4vsq2y5dlnihfmzy95q3xjbfl5cm1y0xwzdm7ibbzx";
+      sha256 = "15np60qj069235gnmgsv3yy3jlj2w4ypdh5dblhxcrwq8fhawcwy";
       type = "gem";
     };
-    version = "0.1.1";
+    version = "0.2.0";
   };
   ronin-support = {
     dependencies = [
@@ -793,46 +1280,81 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k2vs6mkcyx0h7k3rjs2bwqimhkfa2m50ll8rgm7zygxz3f6gny3";
+      sha256 = "0ap094r3j35s9nv9n891s78ddzfixg27fbfcqrm9r3j2k4m9slrn";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "1.1.0";
+  };
+  ronin-support-web = {
+    dependencies = [
+      "nokogiri"
+      "nokogiri-ext"
+      "ronin-support"
+      "websocket"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1h6gpvhf0gcm3k04kbpvkbykfp5prhhmgv1b2p1y4b5gx5ym5dax";
+      type = "gem";
+    };
+    version = "0.1.0.1";
   };
   ronin-vulns = {
     dependencies = [
       "ronin-core"
+      "ronin-db"
       "ronin-support"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p00xrj71436g301b0wnq23ps89x4g9mmzvkghw9sqyfazgc829f";
+      sha256 = "0jq26cblzxf8mmbs8mx6xmkqn9qd2ahha1mgmsawdfacci6vb94d";
       type = "gem";
     };
-    version = "0.1.4";
+    version = "0.2.0";
   };
   ronin-web = {
     dependencies = [
-      "mechanize"
       "nokogiri"
       "nokogiri-diff"
-      "nokogiri-ext"
       "open_namespace"
+      "robots"
       "ronin-core"
       "ronin-support"
+      "ronin-support-web"
+      "ronin-vulns"
+      "ronin-web-browser"
       "ronin-web-server"
+      "ronin-web-session_cookie"
       "ronin-web-spider"
       "ronin-web-user_agents"
+      "wordlist"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06rh7hrkj4yl6pn1m3isfim2sk5vb3ap3rba91bw7drcqsra7fmw";
+      sha256 = "0glvkc2fl5j1df2q18b87bfgbwp8za8g53p8h5jkmqzrjh76m7dl";
       type = "gem";
     };
-    version = "1.0.2";
+    version = "2.0.0";
+  };
+  ronin-web-browser = {
+    dependencies = [
+      "ferrum"
+      "ronin-support"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0d0d4mw5gs3a8a0pzvnil4sbhyh84davly0q2z2h7967dxa7rfyg";
+      type = "gem";
+    };
+    version = "0.1.0";
   };
   ronin-web-server = {
     dependencies = [
@@ -851,6 +1373,21 @@
     };
     version = "0.1.1";
   };
+  ronin-web-session_cookie = {
+    dependencies = [
+      "python-pickle"
+      "rack-session"
+      "ronin-support"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "04nz75h0xvzzxz1iqqq2mf4jkzf0i69l8fwd68qfbp8f282rc1r6";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
   ronin-web-spider = {
     dependencies = [
       "ronin-support"
@@ -860,10 +1397,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0592llhzm8miy0lj4xsb4h0ppy18wmwqi54rjzzsm7h3d2py7iv9";
+      sha256 = "0yl1dd1dvh2gi476y356fgd9dg83480fm9s1pcvzkgdxc2a43lrw";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.2.0";
   };
   ronin-web-user_agents = {
     groups = [ "default" ];
@@ -875,6 +1412,20 @@
     };
     version = "0.1.0";
   };
+  ronin-wordlists = {
+    dependencies = [
+      "ronin-core"
+      "wordlist"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "09yb1dnaygq86ahhq9hhh5ddl2ylawjg68m3nz2cv43h85ax2xsa";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
   rouge = {
     groups = [ "default" ];
     platforms = [ ];
@@ -885,17 +1436,42 @@
     };
     version = "3.30.0";
   };
-  ruby-yasm = {
+  ruby-masscan = {
     dependencies = [ "command_mapper" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vf0kdaaysx9kr7v8rl0hl0j73zkfkg7zqvg0b41sgfg3zfib0ap";
+      sha256 = "018jjdah2zyw12wcyk0qmislysb9847wisyv593r4f9m8aq5ppbi";
       type = "gem";
     };
     version = "0.3.0";
   };
+  ruby-nmap = {
+    dependencies = [
+      "command_mapper"
+      "nokogiri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17a0qgj0sk8dyw80pnvih81027f1mnf4a1xh1vj6x48xajzvsdmy";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  ruby-yasm = {
+    dependencies = [ "command_mapper" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06gdp5d5mw7rs4qh6m2nar8yir8di0n8cqrc5ls6zpw18lsbzyfd";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
   ruby2_keywords = {
     groups = [ "default" ];
     platforms = [ ];
@@ -906,15 +1482,31 @@
     };
     version = "0.0.5";
   };
-  rubyntlm = {
+  securerandom = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
+      type = "gem";
+    };
+    version = "0.4.1";
+  };
+  sidekiq = {
+    dependencies = [
+      "connection_pool"
+      "logger"
+      "rack"
+      "redis-client"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b8hczk8hysv53ncsqzx4q6kma5gy5lqc7s5yx8h64x3vdb18cjv";
+      sha256 = "05navs6f5904mqkrdmfafan448c5sn41aah2hb6rfbsn66a9rcjy";
       type = "gem";
     };
-    version = "0.6.3";
+    version = "7.3.7";
   };
   sinatra = {
     dependencies = [
@@ -927,10 +1519,38 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00541cnypsh1mnilfxxqlz6va9afrixf9m1asn4wzjp5m59777p8";
+      sha256 = "01wq20aqk5kfggq3wagx5xr1cz0x08lg6dxbk9yhd1sf0d6pywkf";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  sinatra-contrib = {
+    dependencies = [
+      "multi_json"
+      "mustermann"
+      "rack-protection"
+      "sinatra"
+      "tilt"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1hggy6m87bam8h3hs2d7m9wnfgw0w3fzwi60jysyj8icxghsjchc";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  sinatra-flash = {
+    dependencies = [ "sinatra" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vhpyzv3nvx6rl01pgzg5a9wdarb5iccj73gvk6hv1218gd49w7y";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "0.3.0";
   };
   spidr = {
     dependencies = [ "nokogiri" ];
@@ -938,10 +1558,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15gjqry61z93f4p84x5b1bi6f65xd4djax0563ljngmsckyg7xg5";
+      sha256 = "02ww7p3pdhmg56i5b3215grs5mrlgq5x53a5v8in8d9iinp40fhw";
       type = "gem";
     };
-    version = "0.7.0";
+    version = "0.7.1";
   };
   sqlite3 = {
     dependencies = [ "mini_portile2" ];
@@ -949,40 +1569,50 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15415lmz69jbzl6nch4q5l2jxv054676nk6y0vgy0g3iklmjrxvc";
+      sha256 = "073hd24qwx9j26cqbk0jma0kiajjv9fb8swv9rnz8j4mf0ygcxzs";
       type = "gem";
     };
-    version = "1.6.6";
+    version = "1.7.3";
   };
   stringio = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ix96dxbjqlpymdigb4diwrifr0bq7qhsrng95fkkp18av326nqk";
+      sha256 = "0cd1kdrf62p2ya3ia4rz49d5012bqinvqjmcgkakknswz0l1hkr0";
       type = "gem";
     };
-    version = "3.0.8";
+    version = "3.1.2";
   };
   tdiff = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rjvqyyxrybzhaqmgh4zjcdrvmqyqcqqbq4vda39idhrqcd2gy67";
+      sha256 = "0c4kaj6yqh84rln9iixvcngyf0ghrcr9baysvdr2cjbyh19vwnv8";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  thread-local = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ryjgfwcsbkxph1l24x87p1yabnnbqy958s57w37iwhf3z9nid9g";
       type = "gem";
     };
-    version = "0.3.4";
+    version = "1.1.0";
   };
   tilt = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p3l7v619hwfi781l3r7ypyv1l8hivp09r18kmkn6g11c4yr1pc2";
+      sha256 = "059v569b4wi53g7wx0rld3mixfkildvdgfyq8hcikn0gzfgim1rw";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "2.5.0";
   };
   time = {
     dependencies = [ "date" ];
@@ -990,30 +1620,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13pzdsgf3v06mymzipcpa7p80shyw328ybn775nzpnhc6n8y9g30";
+      sha256 = "0qgarmdyqypzsaanf4w9vqrd9axrcrjqilxwrfmxp954102kcpq3";
       type = "gem";
     };
-    version = "0.2.2";
+    version = "0.4.1";
   };
   timeout = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d9cvm0f4zdpwa795v3zv4973y5zk59j7s1x3yn90jjrhcz1yvfd";
+      sha256 = "03p31w5ghqfsbz5mcjzvwgkw3h9lbvbknqvrdliy8pxmn9wz02cm";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.4.3";
   };
-  timers = {
+  traces = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pjzipnmzfywvgsr3gxwj6nmg47lz4700g0q71jgcy1z6rb7dn7p";
+      sha256 = "1zxbxbgf33fxniycgqvgscad4jvil9pywwdg7q8bx5ym40lbdg0k";
       type = "gem";
     };
-    version = "4.3.5";
+    version = "0.14.1";
   };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
@@ -1026,56 +1656,59 @@
     };
     version = "2.0.6";
   };
-  unf = {
-    dependencies = [ "unf_ext" ];
+  uri-query_params = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
+      sha256 = "0z7w39zz9pfs5zcjkk5ga6q0yadc82kn1wlhmj6f56bj0jpdnlbi";
       type = "gem";
     };
-    version = "0.1.4";
+    version = "0.8.2";
   };
-  unf_ext = {
+  webrick = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yj2nz2l101vr1x9w2k83a0fag1xgnmjwp8w8rw4ik2rwcz65fch";
+      sha256 = "12d9n8hll67j737ym2zw4v23cn4vxyfkb6vyv1rzpwv6y6a3qbdl";
       type = "gem";
     };
-    version = "0.0.8.2";
+    version = "1.9.1";
   };
-  uri-query_params = {
+  websocket = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08i91q1q2fvjq7n21p4f4pryi8b9msknrgwz132spvhm4l55n6l6";
+      sha256 = "0dr78vh3ag0d1q5gfd8960g1ca9g6arjd2w54mffid8h4i7agrxp";
       type = "gem";
     };
-    version = "0.8.1";
+    version = "1.2.11";
   };
-  webrick = {
+  websocket-driver = {
+    dependencies = [
+      "base64"
+      "websocket-extensions"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13qm7s0gr2pmfcl7dxrmq38asaza4w0i2n9my4yzs499j731wh8r";
+      sha256 = "1d26l4qn55ivzahbc7fwc4k4z3j7wzym05i9n77i4mslrpr9jv85";
       type = "gem";
     };
-    version = "1.8.1";
+    version = "0.7.7";
   };
-  webrobots = {
+  websocket-extensions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19ndcbba8s8m62hhxxfwn83nax34rg2k5x066awa23wknhnamg7b";
+      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
       type = "gem";
     };
-    version = "0.1.2";
+    version = "0.1.5";
   };
   woothee = {
     groups = [ "default" ];
@@ -1092,9 +1725,19 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06d4nj2nd172sn5yjw9qmpz7zqnymadbsxph741yx2h9va8q0qgd";
+      sha256 = "1lg0sp95ny4i62n9zw0mc87i5vdrwm4g692f0lv9wc6ad0xd5gmd";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.1.1";
+  };
+  zeitwerk = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mi7b90hvc6nqv37q27df4i2m27yy56yfy2ki5073474a1h9hi89";
+      type = "gem";
+    };
+    version = "2.7.1";
   };
 }
