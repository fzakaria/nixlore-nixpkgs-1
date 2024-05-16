From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ejabberd: test rfc42 settings
Date: Thu, 16 May 2024 23:27:25 +0000
Message-ID: <312316.patch.befe8b01ab9a@nixpkgs.nixlore.dev>
In-Reply-To: <312316@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316/commits/befe8b01ab9a1215561b6060540fd0a8efc95bee
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/ejabberd.nix | 649 ++++++++++++++++++++++------------
 1 file changed, 417 insertions(+), 232 deletions(-)

diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
index 8af378322aa9..0b703fe879ee 100644
--- a/nixos/tests/xmpp/ejabberd.nix
+++ b/nixos/tests/xmpp/ejabberd.nix
@@ -16,7 +16,11 @@ import ../make-test-python.nix (
     };
     nodes = {
       client =
-        { nodes, pkgs, ... }:
+        {
+          nodes,
+          pkgs,
+          ...
+        }:
         {
           security.pki.certificateFiles = [ "${cert pkgs}/cert.pem" ];
           networking.extraHosts = ''
@@ -30,7 +34,11 @@ import ../make-test-python.nix (
           ];
         };
       server =
-        { config, pkgs, ... }:
+        {
+          config,
+          pkgs,
+          ...
+        }:
         {
           security.pki.certificateFiles = [ "${cert pkgs}/cert.pem" ];
           networking.extraHosts = ''
@@ -43,242 +51,398 @@ import ../make-test-python.nix (
           };
 
           systemd.services.ejabberd.serviceConfig.TimeoutStartSec = "15min";
-          environment.etc."ejabberd.yml" = {
-            user = "ejabberd";
-            mode = "0600";
-            text = ''
-              loglevel: 3
 
-              hosts:
-                - "example.com"
+          networking.firewall.enable = false;
 
-              listen:
-                -
-                  port: 5222
-                  module: ejabberd_c2s
-                  zlib: false
-                  max_stanza_size: 65536
-                  shaper: c2s_shaper
-                  access: c2s
-                  starttls: true
-                -
-                  port: 5269
-                  ip: "::"
-                  module: ejabberd_s2s_in
-                -
-                  port: 5347
-                  ip: "127.0.0.1"
-                  module: ejabberd_service
-                  access: local
-                  shaper: fast
-                -
-                  port: 5444
-                  module: ejabberd_http
-                  request_handlers:
-                    "/upload": mod_http_upload
+          specialisation = {
+            configfile.configuration =
+              { ... }:
+              {
+                environment.etc."ejabberd.yml" = {
+                  user = "ejabberd";
+                  mode = "0600";
+                  text = ''
+                    loglevel: 3
 
-              certfiles:
-                - ${cert pkgs}/key.pem
-                - ${cert pkgs}/cert.pem
+                    hosts:
+                      - "example.com"
 
-              ## Disabling digest-md5 SASL authentication. digest-md5 requires plain-text
-              ## password storage (see auth_password_format option).
-              disable_sasl_mechanisms: "digest-md5"
+                    listen:
+                      -
+                        port: 5222
+                        module: ejabberd_c2s
+                        zlib: false
+                        max_stanza_size: 65536
+                        shaper: c2s_shaper
+                        access: c2s
+                        starttls: true
+                      -
+                        port: 5269
+                        ip: "::"
+                        module: ejabberd_s2s_in
+                      -
+                        port: 5347
+                        ip: "127.0.0.1"
+                        module: ejabberd_service
+                        access: local
+                        shaper: fast
+                      -
+                        port: 5444
+                        module: ejabberd_http
+                        request_handlers:
+                          "/upload": mod_http_upload
 
-              ## Outgoing S2S options
-              ## Preferred address families (which to try first) and connect timeout
-              ## in seconds.
-              outgoing_s2s_families:
-                 - ipv4
-                 - ipv6
+                    certfiles:
+                      - ${cert pkgs}/key.pem
+                      - ${cert pkgs}/cert.pem
 
-              ## auth_method: Method used to authenticate the users.
-              ## The default method is the internal.
-              ## If you want to use a different method,
-              ## comment this line and enable the correct ones.
-              auth_method: internal
+                    ## Disabling digest-md5 SASL authentication. digest-md5 requires plain-text
+                    ## password storage (see auth_password_format option).
+                    disable_sasl_mechanisms: "digest-md5"
 
-              ## Store the plain passwords or hashed for SCRAM:
-              ## auth_password_format: plain
-              auth_password_format: scram
+                    ## Outgoing S2S options
+                    ## Preferred address families (which to try first) and connect timeout
+                    ## in seconds.
+                    outgoing_s2s_families:
+                       - ipv4
+                       - ipv6
 
-              ###'  TRAFFIC SHAPERS
-              shaper:
-                # in B/s
-                normal: 1000000
-                fast: 50000000
+                    ## auth_method: Method used to authenticate the users.
+                    ## The default method is the internal.
+                    ## If you want to use a different method,
+                    ## comment this line and enable the correct ones.
+                    auth_method: internal
 
-              ## This option specifies the maximum number of elements in the queue
-              ## of the FSM. Refer to the documentation for details.
-              max_fsm_queue: 1000
+                    ## Store the plain passwords or hashed for SCRAM:
+                    ## auth_password_format: plain
+                    auth_password_format: scram
 
-              ###'   ACCESS CONTROL LISTS
-              acl:
-                ## The 'admin' ACL grants administrative privileges to XMPP accounts.
-                ## You can put here as many accounts as you want.
-                admin:
-                   user:
-                     - "root": "example.com"
+                    ###'  TRAFFIC SHAPERS
+                    shaper:
+                      # in B/s
+                      normal: 1000000
+                      fast: 50000000
 
-                ## Local users: don't modify this.
-                local:
-                  user_regexp: ""
+                    ## This option specifies the maximum number of elements in the queue
+                    ## of the FSM. Refer to the documentation for details.
+                    max_fsm_queue: 1000
 
-                ## Loopback network
-                loopback:
-                  ip:
-                    - "127.0.0.0/8"
-                    - "::1/128"
-                    - "::FFFF:127.0.0.1/128"
+                    ###'   ACCESS CONTROL LISTS
+                    acl:
+                      ## The 'admin' ACL grants administrative privileges to XMPP accounts.
+                      ## You can put here as many accounts as you want.
+                      admin:
+                         user:
+                           - "root": "example.com"
 
-              ###'  SHAPER RULES
-              shaper_rules:
-                ## Maximum number of simultaneous sessions allowed for a single user:
-                max_user_sessions: 10
-                ## Maximum number of offline messages that users can have:
-                max_user_offline_messages:
-                  - 5000: admin
-                  - 1024
-                ## For C2S connections, all users except admins use the "normal" shaper
-                c2s_shaper:
-                  - none: admin
-                  - normal
-                ## All S2S connections use the "fast" shaper
-                s2s_shaper: fast
+                      ## Local users: don't modify this.
+                      local:
+                        user_regexp: ""
 
-              ###'  ACCESS RULES
-              access_rules:
-                ## This rule allows access only for local users:
-                local:
-                  - allow: local
-                ## Only non-blocked users can use c2s connections:
-                c2s:
-                  - deny: blocked
-                  - allow
-                ## Only admins can send announcement messages:
-                announce:
-                  - allow: admin
-                ## Only admins can use the configuration interface:
-                configure:
-                  - allow: admin
-                ## Only accounts of the local ejabberd server can create rooms:
-                muc_create:
-                  - allow: local
-                ## Only accounts on the local ejabberd server can create Pubsub nodes:
-                pubsub_createnode:
-                  - allow: local
-                ## In-band registration allows registration of any possible username.
-                ## To disable in-band registration, replace 'allow' with 'deny'.
-                register:
-                  - allow
-                ## Only allow to register from localhost
-                trusted_network:
-                  - allow: loopback
+                      ## Loopback network
+                      loopback:
+                        ip:
+                          - "127.0.0.0/8"
+                          - "::1/128"
+                          - "::FFFF:127.0.0.1/128"
 
-              ## ===============
-              ## API PERMISSIONS
-              ## ===============
-              ##
-              ## This section allows you to define who and using what method
-              ## can execute commands offered by ejabberd.
-              ##
-              ## By default "console commands" section allow executing all commands
-              ## issued using ejabberdctl command, and "admin access" section allows
-              ## users in admin acl that connect from 127.0.0.1 to  execute all
-              ## commands except start and stop with any available access method
-              ## (ejabberdctl, http-api, xmlrpc depending what is enabled on server).
-              ##
-              ## If you remove "console commands" there will be one added by
-              ## default allowing executing all commands, but if you just change
-              ## permissions in it, version from config file will be used instead
-              ## of default one.
-              ##
-              api_permissions:
-                "console commands":
-                  from:
-                    - ejabberd_ctl
-                  who: all
-                  what: "*"
+                    ###'  SHAPER RULES
+                    shaper_rules:
+                      ## Maximum number of simultaneous sessions allowed for a single user:
+                      max_user_sessions: 10
+                      ## Maximum number of offline messages that users can have:
+                      max_user_offline_messages:
+                        - 5000: admin
+                        - 1024
+                      ## For C2S connections, all users except admins use the "normal" shaper
+                      c2s_shaper:
+                        - none: admin
+                        - normal
+                      ## All S2S connections use the "fast" shaper
+                      s2s_shaper: fast
 
-              language: "en"
+                    ###'  ACCESS RULES
+                    access_rules:
+                      ## This rule allows access only for local users:
+                      local:
+                        - allow: local
+                      ## Only non-blocked users can use c2s connections:
+                      c2s:
+                        - deny: blocked
+                        - allow
+                      ## Only admins can send announcement messages:
+                      announce:
+                        - allow: admin
+                      ## Only admins can use the configuration interface:
+                      configure:
+                        - allow: admin
+                      ## Only accounts of the local ejabberd server can create rooms:
+                      muc_create:
+                        - allow: local
+                      ## Only accounts on the local ejabberd server can create Pubsub nodes:
+                      pubsub_createnode:
+                        - allow: local
+                      ## In-band registration allows registration of any possible username.
+                      ## To disable in-band registration, replace 'allow' with 'deny'.
+                      register:
+                        - allow
+                      ## Only allow to register from localhost
+                      trusted_network:
+                        - allow: loopback
 
-              ###'  MODULES
-              ## Modules enabled in all ejabberd virtual hosts.
-              modules:
-                mod_adhoc: {}
-                mod_announce: # recommends mod_adhoc
-                  access: announce
-                mod_blocking: {} # requires mod_privacy
-                mod_caps: {}
-                mod_carboncopy: {}
-                mod_client_state: {}
-                mod_configure: {} # requires mod_adhoc
-                ## mod_delegation: {} # for xep0356
-                mod_disco: {}
-                #mod_irc:
-                #  host: "irc.@HOST@"
-                #  default_encoding: "utf-8"
-                ## mod_bosh: {}
-                ## mod_http_fileserver:
-                ##   docroot: "/var/www"
-                ##   accesslog: "/var/log/ejabberd/access.log"
-                mod_http_upload:
-                  thumbnail: false # otherwise needs the identify command from ImageMagick installed
-                  put_url: "http://@HOST@:5444/upload"
-                ##   # docroot: "@HOME@/upload"
-                #mod_http_upload_quota:
-                #  max_days: 14
-                mod_last: {}
-                ## XEP-0313: Message Archive Management
-                ## You might want to setup a SQL backend for MAM because the mnesia database is
-                ## limited to 2GB which might be exceeded on large servers
-                mod_mam: {}
-                mod_muc:
-                  host: "muc.@HOST@"
-                  access:
-                    - allow
-                  access_admin:
-                    - allow: admin
-                  access_create: muc_create
-                  access_persistent: muc_create
-                mod_muc_admin: {}
-                mod_muc_log: {}
-                mod_offline:
-                  access_max_user_messages: max_user_offline_messages
-                mod_ping: {}
-                ## mod_pres_counter:
-                ##   count: 5
-                ##   interval: 60
-                mod_privacy: {}
-                mod_private: {}
-                mod_roster:
-                    versioning: true
-                mod_shared_roster: {}
-                mod_stats: {}
-                mod_time: {}
-                mod_vcard:
-                  search: false
-                mod_vcard_xupdate: {}
-                ## Convert all avatars posted by Android clients from WebP to JPEG
-                mod_avatar: {}
-                #  convert:
-                #    webp: jpeg
-                mod_version: {}
-                mod_stream_mgmt: {}
-                ##   The module for S2S dialback (XEP-0220). Please note that you cannot
-                ##   rely solely on dialback if you want to federate with other servers,
-                ##   because a lot of servers have dialback disabled and instead rely on
-                ##   PKIX authentication. Make sure you have proper certificates installed
-                ##   and check your accessibility at https://check.messaging.one/
-                mod_s2s_dialback: {}
-                mod_pubsub:
-                  plugins:
-                    - "pep"
-                mod_push: {}
-            '';
-          };
+                    ## ===============
+                    ## API PERMISSIONS
+                    ## ===============
+                    ##
+                    ## This section allows you to define who and using what method
+                    ## can execute commands offered by ejabberd.
+                    ##
+                    ## By default "console commands" section allow executing all commands
+                    ## issued using ejabberdctl command, and "admin access" section allows
+                    ## users in admin acl that connect from 127.0.0.1 to  execute all
+                    ## commands except start and stop with any available access method
+                    ## (ejabberdctl, http-api, xmlrpc depending what is enabled on server).
+                    ##
+                    ## If you remove "console commands" there will be one added by
+                    ## default allowing executing all commands, but if you just change
+                    ## permissions in it, version from config file will be used instead
+                    ## of default one.
+                    ##
+                    api_permissions:
+                      "console commands":
+                        from:
+                          - ejabberd_ctl
+                        who: all
+                        what: "*"
 
-          networking.firewall.enable = false;
+                    language: "en"
+
+                    ###'  MODULES
+                    ## Modules enabled in all ejabberd virtual hosts.
+                    modules:
+                      mod_adhoc: {}
+                      mod_announce: # recommends mod_adhoc
+                        access: announce
+                      mod_blocking: {} # requires mod_privacy
+                      mod_caps: {}
+                      mod_carboncopy: {}
+                      mod_client_state: {}
+                      mod_configure: {} # requires mod_adhoc
+                      ## mod_delegation: {} # for xep0356
+                      mod_disco: {}
+                      #mod_irc:
+                      #  host: "irc.@HOST@"
+                      #  default_encoding: "utf-8"
+                      ## mod_bosh: {}
+                      ## mod_http_fileserver:
+                      ##   docroot: "/var/www"
+                      ##   accesslog: "/var/log/ejabberd/access.log"
+                      mod_http_upload:
+                        thumbnail: false # otherwise needs the identify command from ImageMagick installed
+                        put_url: "http://@HOST@:5444/upload"
+                      ##   # docroot: "@HOME@/upload"
+                      #mod_http_upload_quota:
+                      #  max_days: 14
+                      mod_last: {}
+                      ## XEP-0313: Message Archive Management
+                      ## You might want to setup a SQL backend for MAM because the mnesia database is
+                      ## limited to 2GB which might be exceeded on large servers
+                      mod_mam: {}
+                      mod_muc:
+                        host: "muc.@HOST@"
+                        access:
+                          - allow
+                        access_admin:
+                          - allow: admin
+                        access_create: muc_create
+                        access_persistent: muc_create
+                      mod_muc_admin: {}
+                      mod_muc_log: {}
+                      mod_offline:
+                        access_max_user_messages: max_user_offline_messages
+                      mod_ping: {}
+                      ## mod_pres_counter:
+                      ##   count: 5
+                      ##   interval: 60
+                      mod_privacy: {}
+                      mod_private: {}
+                      mod_roster:
+                          versioning: true
+                      mod_shared_roster: {}
+                      mod_stats: {}
+                      mod_time: {}
+                      mod_vcard:
+                        search: false
+                      mod_vcard_xupdate: {}
+                      ## Convert all avatars posted by Android clients from WebP to JPEG
+                      mod_avatar: {}
+                      #  convert:
+                      #    webp: jpeg
+                      mod_version: {}
+                      mod_stream_mgmt: {}
+                      ##   The module for S2S dialback (XEP-0220). Please note that you cannot
+                      ##   rely solely on dialback if you want to federate with other servers,
+                      ##   because a lot of servers have dialback disabled and instead rely on
+                      ##   PKIX authentication. Make sure you have proper certificates installed
+                      ##   and check your accessibility at https://check.messaging.one/
+                      mod_s2s_dialback: {}
+                      mod_pubsub:
+                        plugins:
+                          - "pep"
+                      mod_push: {}
+                  '';
+                };
+              };
+            rfc42settings.configuration =
+              { ... }:
+              {
+                services.ejabberd.settings = {
+                  access_rules = {
+                    announce = [ { allow = "admin"; } ];
+                    c2s = [
+                      { deny = "blocked"; }
+                      "allow"
+                    ];
+                    configure = [ { allow = "admin"; } ];
+                    local = [ { allow = "local"; } ];
+                    muc_create = [ { allow = "local"; } ];
+                    pubsub_createnode = [ { allow = "local"; } ];
+                    register = [ "allow" ];
+                    trusted_network = [ { allow = "loopback"; } ];
+                  };
+                  acl = {
+                    admin = {
+                      user = [ { root = "example.com"; } ];
+                    };
+                    local = {
+                      user_regexp = "";
+                    };
+                    loopback = {
+                      ip = [
+                        "127.0.0.0/8"
+                        "::1/128"
+                        "::FFFF:127.0.0.1/128"
+                      ];
+                    };
+                  };
+                  api_permissions = {
+                    "console commands" = {
+                      from = [ "ejabberd_ctl" ];
+                      what = "*";
+                      who = "all";
+                    };
+                  };
+                  auth_method = "internal";
+                  auth_password_format = "scram";
+                  disable_sasl_mechanisms = "digest-md5";
+                  hosts = [ "example.com" ];
+                  language = "en";
+                  listen = [
+                    {
+                      access = "c2s";
+                      max_stanza_size = 65536;
+                      module = "ejabberd_c2s";
+                      port = 5222;
+                      shaper = "c2s_shaper";
+                      zlib = false;
+                    }
+                    {
+                      ip = "::";
+                      module = "ejabberd_s2s_in";
+                      port = 5269;
+                    }
+                    {
+                      access = "local";
+                      ip = "127.0.0.1";
+                      module = "ejabberd_service";
+                      port = 5347;
+                      shaper = "fast";
+                    }
+                    {
+                      module = "ejabberd_http";
+                      port = 5444;
+                      request_handlers = {
+                        "/upload" = "mod_http_upload";
+                      };
+                    }
+                  ];
+                  loglevel = 3;
+                  max_fsm_queue = 1000;
+                  modules = {
+                    mod_adhoc = { };
+                    mod_announce = {
+                      access = "announce";
+                    };
+                    mod_avatar = { };
+                    mod_blocking = { };
+                    mod_caps = { };
+                    mod_carboncopy = { };
+                    mod_client_state = { };
+                    mod_configure = { };
+                    mod_disco = { };
+                    mod_http_upload = {
+                      put_url = "http://@HOST@:5444/upload";
+                      thumbnail = false;
+                    };
+                    mod_last = { };
+                    mod_mam = { };
+                    mod_muc = {
+                      access = [ "allow" ];
+                      access_admin = [ { allow = "admin"; } ];
+                      access_create = "muc_create";
+                      access_persistent = "muc_create";
+                      host = "muc.@HOST@";
+                    };
+                    mod_muc_admin = { };
+                    mod_muc_log = { };
+                    mod_offline = {
+                      access_max_user_messages = "max_user_offline_messages";
+                    };
+                    mod_ping = { };
+                    mod_privacy = { };
+                    mod_private = { };
+                    mod_pubsub = {
+                      plugins = [ "pep" ];
+                    };
+                    mod_push = { };
+                    mod_roster = {
+                      versioning = true;
+                    };
+                    mod_s2s_dialback = { };
+                    mod_shared_roster = { };
+                    mod_stats = { };
+                    mod_stream_mgmt = { };
+                    mod_time = { };
+                    mod_vcard = {
+                      search = false;
+                    };
+                    mod_vcard_xupdate = { };
+                    mod_version = { };
+                  };
+                  outgoing_s2s_families = [
+                    "ipv4"
+                    "ipv6"
+                  ];
+                  shaper = {
+                    fast = 50000000;
+                    normal = 1000000;
+                  };
+                  shaper_rules = {
+                    c2s_shaper = [
+                      { none = "admin"; }
+                      "normal"
+                    ];
+                    max_user_offline_messages = [
+                      { "5000" = "admin"; }
+                      1024
+                    ];
+                    max_user_sessions = 10;
+                    s2s_shaper = "fast";
+                  };
+                };
+                networking.firewall.enable = false;
+              };
+          };
         };
     };
 
@@ -286,21 +450,42 @@ import ../make-test-python.nix (
       { nodes, ... }:
       ''
         ejabberd_prefix = "su ejabberd -s $(which ejabberdctl) "
+        with subtest("config file"):
+          server.succeed(
+            '${nodes.server.system.build.toplevel}/specialisation/configfile/bin/switch-to-configuration test',
+          )
+          server.wait_for_unit("ejabberd.service")
+
+          assert "status: started" in server.succeed(ejabberd_prefix + "status")
 
-        server.wait_for_unit("ejabberd.service")
+          server.succeed(
+              ejabberd_prefix + "register azurediamond example.com hunter2",
+              ejabberd_prefix + "register cthon98 example.com nothunter2",
+          )
+          server.fail(ejabberd_prefix + "register asdf wrong.domain")
+          client.succeed("send-message")
+          server.succeed(
+              ejabberd_prefix + "unregister cthon98 example.com",
+              ejabberd_prefix + "unregister azurediamond example.com",
+          )
+        with subtest("rfc42 settings"):
+          server.succeed(
+            '${nodes.server.system.build.toplevel}/specialisation/rfc42settings/bin/switch-to-configuration test',
+          )
+          server.wait_for_unit("ejabberd.service")
 
-        assert "status: started" in server.succeed(ejabberd_prefix + "status")
+          assert "status: started" in server.succeed(ejabberd_prefix + "status")
 
-        server.succeed(
-            ejabberd_prefix + "register azurediamond example.com hunter2",
-            ejabberd_prefix + "register cthon98 example.com nothunter2",
-        )
-        server.fail(ejabberd_prefix + "register asdf wrong.domain")
-        client.succeed("send-message")
-        server.succeed(
-            ejabberd_prefix + "unregister cthon98 example.com",
-            ejabberd_prefix + "unregister azurediamond example.com",
-        )
+          server.succeed(
+              ejabberd_prefix + "register azurediamond example.com hunter2",
+              ejabberd_prefix + "register cthon98 example.com nothunter2",
+          )
+          server.fail(ejabberd_prefix + "register asdf wrong.domain")
+          client.succeed("send-message")
+          server.succeed(
+              ejabberd_prefix + "unregister cthon98 example.com",
+              ejabberd_prefix + "unregister azurediamond example.com",
+          )
       '';
   }
 )
