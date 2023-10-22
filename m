From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: fix "Can't open config file /etc/xrdp/sesman.ini"
Date: Sun, 22 Oct 2023 15:52:27 +0000
Message-ID: <262768.patch.97914e6a0b6b@nixpkgs.nixlore.dev>
In-Reply-To: <262768@nixpkgs.nixlore.dev>
References: <262768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262768/commits/97914e6a0b6be152550e49e927d676651b59a2b2
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"/etc/xrdp/sesman.ini" was hardcoded in xrdp-charsrv
---
 .../remote/xrdp/dynamic_config.patch          | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
index 5c97beeb6701..131756fb5d8e 100644
--- a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
+++ b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
@@ -374,3 +374,36 @@ index e67d9477..8bc718a0 100644
                      s_push_layer(s, iso_hdr, 4);
                      out_uint16_le(s, 103);
                      out_uint32_le(s, 16); /* key up */
+diff --git a/sesman/chansrv/chansrv.c b/sesman/chansrv/chansrv.c
+index ef3960ed..86a8b6da 100644
+--- a/sesman/chansrv/chansrv.c
++++ b/sesman/chansrv/chansrv.c
+@@ -1703,10 +1703,12 @@ main(int argc, char **argv)
+         return 1;
+     }
+
+-    /*
+-     * The user is unable at present to override the sysadmin-provided
+-     * sesman.ini location */
+-    config_path = XRDP_CFG_PATH "/sesman.ini";
++    if (argc < 2) {
++        g_writeln("usage: %s sesman.ini", argv[0]);
++        return 1;
++    }
++    config_path = argv[1];
++
+     if ((g_cfg = config_read(0, config_path)) == NULL)
+     {
+         main_cleanup();
+diff --git a/sesman/session.c b/sesman/session.c
+index d352f5e8..3dbcc47c 100644
+--- a/sesman/session.c
++++ b/sesman/session.c
+@@ -410,6 +410,7 @@ session_start_chansrv(char *username, int display)
+                    XRDP_SBIN_PATH);
+
+         list_add_item(chansrv_params, (intptr_t) g_strdup(exe_path));
++        list_add_item(chansrv_params, (intptr_t) g_strdup(g_cfg->sesman_ini));
+         list_add_item(chansrv_params, 0); /* mandatory */
+
+         env_set_user(username, 0, display,
